
import hashlib
import json
import secrets
from contextlib import asynccontextmanager
from datetime import datetime, timedelta, timezone

from fastapi import FastAPI, HTTPException, Depends
from fastapi.security import HTTPBearer, HTTPAuthorizationCredentials
from pydantic import BaseModel
from pydantic_settings import BaseSettings
from redis.asyncio import Redis
from redis.exceptions import RedisError


class Settings(BaseSettings):
    redis_url: str | None = None
    guest_session_ttl_seconds: int = 3600


settings = Settings()
redis_client: Redis | None = None
bearer_scheme = HTTPBearer(auto_error=False)


@asynccontextmanager
async def lifespan(app: FastAPI):
    global redis_client

    if settings.redis_url:
        redis_client = Redis.from_url(
            settings.redis_url,
            decode_responses=True
        )
        try:
            await redis_client.ping()
        except RedisError:
            await redis_client.aclose()
            redis_client = None
            raise RuntimeError("Redis connection failed")

    yield

    if redis_client:
        await redis_client.aclose()
        redis_client = None


app = FastAPI(
    title="CHILD AI Backend",
    version="0.1.0",
    lifespan=lifespan
)


class GuestSessionResponse(BaseModel):
    session_token: str
    expires_at: datetime
    expires_in_seconds: int
    memory_enabled: bool = False
    permanent_file_storage: bool = False


def get_session_key(token: str) -> str:
    token_hash = hashlib.sha256(token.encode()).hexdigest()
    return f"child_ai:guest:{token_hash}"


@app.get("/health")
async def health():
    return {
        "status": "ok",
        "service": "CHILD AI Backend"
    }


@app.post("/guest/session", response_model=GuestSessionResponse)
async def create_guest_session():
    if redis_client is None:
        raise HTTPException(
            status_code=503,
            detail="Guest session service is not configured"
        )

    token = secrets.token_urlsafe(32)
    ttl = settings.guest_session_ttl_seconds

    now = datetime.now(timezone.utc)
    expires_at = now + timedelta(seconds=ttl)

    session_data = {
        "type": "guest",
        "created_at": now.isoformat(),
        "expires_at": expires_at.isoformat(),
        "memory_enabled": False,
        "permanent_file_storage": False
    }

    try:
        await redis_client.set(
            get_session_key(token),
            json.dumps(session_data),
            ex=ttl,
            nx=True
        )
    except RedisError:
        raise HTTPException(
            status_code=503,
            detail="Guest session service is temporarily unavailable"
        )

    return GuestSessionResponse(
        session_token=token,
        expires_at=expires_at,
        expires_in_seconds=ttl
    )


@app.delete("/guest/session")
async def delete_guest_session(
    credentials: HTTPAuthorizationCredentials | None = Depends(
        bearer_scheme
    )
):
    if redis_client is None:
        raise HTTPException(status_code=503, detail="Redis unavailable")

    if credentials is None:
        raise HTTPException(status_code=401, detail="Missing session token")

    try:
        deleted = await redis_client.delete(
            get_session_key(credentials.credentials)
        )
    except RedisError:
        raise HTTPException(status_code=503, detail="Redis unavailable")

    return {"revoked": bool(deleted)}

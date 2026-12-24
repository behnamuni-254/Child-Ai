
import hashlib
import json
from pathlib import Path


class StorageManager:
    def __init__(self, storage_dir="storage_data"):
        self.storage_dir = Path(storage_dir)
        self.storage_dir.mkdir(parents=True, exist_ok=True)

    def save_file(self, filename, content):
        safe_name = Path(filename).name

        if not safe_name:
            raise ValueError("Invalid filename")

        file_path = self.storage_dir / safe_name

        if isinstance(content, str):
            content = content.encode("utf-8")

        file_path.write_bytes(content)

        checksum = hashlib.sha256(content).hexdigest()

        metadata = {
            "filename": safe_name,
            "size": len(content),
            "sha256": checksum
        }

        metadata_path = file_path.with_suffix(
            file_path.suffix + ".json"
        )

        metadata_path.write_text(
            json.dumps(metadata, indent=2),
            encoding="utf-8"
        )

        return metadata

    def verify_file(self, filename):
        safe_name = Path(filename).name
        file_path = self.storage_dir / safe_name

        metadata_path = file_path.with_suffix(
            file_path.suffix + ".json"
        )

        if not file_path.is_file() or not metadata_path.is_file():
            return False

        metadata = json.loads(
            metadata_path.read_text(encoding="utf-8")
        )

        checksum = hashlib.sha256(
            file_path.read_bytes()
        ).hexdigest()

        return checksum == metadata["sha256"]

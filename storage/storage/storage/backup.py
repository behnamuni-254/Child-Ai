
import hashlib
import json
from pathlib import Path
import shutil


class BackupManager:
    def __init__(
        self,
        source_dir="storage_data",
        backup_dir="storage_backup"
    ):
        self.source_dir = Path(source_dir)
        self.backup_dir = Path(backup_dir)

        self.backup_dir.mkdir(
            parents=True,
            exist_ok=True
        )

    def backup_file(self, filename):
        safe_name = Path(filename).name

        if not safe_name:
            raise ValueError("Invalid filename")

        source = self.source_dir / safe_name
        metadata = source.with_suffix(
            source.suffix + ".json"
        )

        if not source.is_file() or not metadata.is_file():
            raise FileNotFoundError("Source file not found")

        data = source.read_bytes()
        expected_hash = json.loads(
            metadata.read_text(encoding="utf-8")
        )["sha256"]

        actual_hash = hashlib.sha256(data).hexdigest()

        if actual_hash != expected_hash:
            raise ValueError("Source file integrity check failed")

        backup = self.backup_dir / safe_name
        backup_metadata = backup.with_suffix(
            backup.suffix + ".json"
        )

        shutil.copy2(source, backup)
        shutil.copy2(metadata, backup_metadata)

        return True

    def restore_file(self, filename):
        safe_name = Path(filename).name

        if not safe_name:
            raise ValueError("Invalid filename")

        backup = self.backup_dir / safe_name
        backup_metadata = backup.with_suffix(
            backup.suffix + ".json"
        )

        if not backup.is_file() or not backup_metadata.is_file():
            raise FileNotFoundError("Backup file not found")

        data = backup.read_bytes()
        expected_hash = json.loads(
            backup_metadata.read_text(encoding="utf-8")
        )["sha256"]

        actual_hash = hashlib.sha256(data).hexdigest()

        if actual_hash != expected_hash:
            raise ValueError("Backup integrity check failed")

        self.source_dir.mkdir(
            parents=True,
            exist_ok=True
        )

        shutil.copy2(backup, self.source_dir / safe_name)
        shutil.copy2(
            backup_metadata,
            self.source_dir / (safe_name + ".json")
        )

        return True

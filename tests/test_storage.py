
from storage import (
    StorageManager,
    BackupManager,
    EncryptionManager,
)


def test_save_and_verify_file(tmp_path):
    manager = StorageManager(tmp_path / "data")

    result = manager.save_file("hello.txt", "CHILD AI")

    assert result["filename"] == "hello.txt"
    assert manager.verify_file("hello.txt")


def test_detect_modified_file(tmp_path):
    manager = StorageManager(tmp_path / "data")

    manager.save_file("hello.txt", "Original")

    file_path = tmp_path / "data" / "hello.txt"
    file_path.write_text("Modified", encoding="utf-8")

    assert not manager.verify_file("hello.txt")


def test_backup_and_restore(tmp_path):
    data_dir = tmp_path / "data"
    backup_dir = tmp_path / "backup"

    manager = StorageManager(data_dir)
    backup = BackupManager(data_dir, backup_dir)

    manager.save_file("hello.txt", "CHILD AI")

    assert backup.backup_file("hello.txt")

    (data_dir / "hello.txt").unlink()
    (data_dir / "hello.txt.json").unlink()

    assert backup.restore_file("hello.txt")
    assert manager.verify_file("hello.txt")


def test_encrypt_and_decrypt():
    encryption = EncryptionManager()

    original = "CHILD AI Storage"

    encrypted = encryption.encrypt(original)
    decrypted = encryption.decrypt(encrypted)

    assert decrypted.decode("utf-8") == original
    assert encrypted != original.encode("utf-8")


import os
from cryptography.fernet import Fernet


class EncryptionManager:
    def __init__(self, key=None):
        self.key = key or Fernet.generate_key()
        self.cipher = Fernet(self.key)

    def get_key(self):
        return self.key.decode("utf-8")

    def encrypt(self, data):
        if isinstance(data, str):
            data = data.encode("utf-8")

        return self.cipher.encrypt(data)

    def decrypt(self, encrypted_data):
        return self.cipher.decrypt(encrypted_data)

    def save_key(self, path="storage.key"):
        with open(path, "wb") as key_file:
            key_file.write(self.key)

    @classmethod
    def load_key(cls, path="storage.key"):
        if not os.path.isfile(path):
            raise FileNotFoundError("Encryption key not found")

        with open(path, "rb") as key_file:
            key = key_file.read()

        return cls(key)

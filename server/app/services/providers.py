from typing import Protocol

class EmailProvider(Protocol):
    def send(self, recipient: str, subject: str, body: str) -> None: ...

class PushProvider(Protocol):
    def send(self, user_id: str, title: str, body: str) -> None: ...

class PaymentProvider(Protocol):
    def create_checkout(self, user_id: str, price_id: str) -> str: ...

class ObjectStorage(Protocol):
    def put(self, key: str, content: bytes, content_type: str) -> str: ...
    def delete(self, key: str) -> None: ...

# Provider integrations intentionally remain adapters. Wire a reputable vendor,
# verify webhook signatures, and store credentials in a secret manager before launch.

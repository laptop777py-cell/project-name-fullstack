from app.security import hash_password, verify_password, create_access_token
from jose import jwt
from app.core.config import settings

def test_password_hash_is_not_plaintext_and_verifies():
    raw = "Correct-Horse-Battery-42!"
    hashed = hash_password(raw)
    assert hashed != raw
    assert verify_password(raw, hashed)
    assert not verify_password("wrong-password", hashed)

def test_access_token_contains_access_type():
    token = create_access_token("123")
    payload = jwt.decode(token, settings.secret_key, algorithms=["HS256"])
    assert payload["sub"] == "123"
    assert payload["type"] == "access"

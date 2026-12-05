from fastapi.testclient import TestClient
from app.main import app

client = TestClient(app)


def test_health():
    response = client.get('/health')
    assert response.status_code == 200
    assert response.json()['status'] == 'ok'


def test_registration_and_owner_scoped_habits():
    email = 'api-test@example.com'
    password = 'Correct-Horse-Battery-42!'
    registered = client.post('/api/v1/auth/register', json={'email': email, 'password': password})
    assert registered.status_code in (201, 409)
    login = client.post('/api/v1/auth/login', json={'email': email, 'password': password})
    assert login.status_code == 200
    token = login.json()['access_token']
    headers = {'Authorization': f'Bearer {token}'}
    created = client.post('/api/v1/habits', json={'title': 'Walk'}, headers=headers)
    assert created.status_code == 201
    assert created.json()['title'] == 'Walk'
    listed = client.get('/api/v1/habits', headers=headers)
    assert listed.status_code == 200
    assert any(item['id'] == created.json()['id'] for item in listed.json())


def test_habits_require_authentication():
    assert client.get('/api/v1/habits').status_code == 401

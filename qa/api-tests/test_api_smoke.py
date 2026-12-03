import requests


def _items(payload):
    if isinstance(payload, list):
        return payload
    for key in ("items", "data", "results"):
        value = payload.get(key)
        if isinstance(value, list):
            return value
    return []


def test_health_endpoint_returns_ok(session, base_url):
    response = session.get(f"{base_url}/health", timeout=10)
    assert response.status_code == 200, response.text


def test_products_endpoint_returns_json_list(session, base_url):
    response = session.get(f"{base_url}/products", timeout=10)
    assert response.status_code == 200, response.text
    assert "application/json" in response.headers.get("Content-Type", "")
    assert isinstance(_items(response.json()), list)


def test_products_respects_pagination(session, base_url):
    response = session.get(f"{base_url}/products", params={"page": 1, "limit": 5}, timeout=10)
    assert response.status_code == 200, response.text
    assert len(_items(response.json())) <= 5


def test_protected_endpoint_rejects_anonymous(session, base_url):
    response = session.get(f"{base_url}/cart", timeout=10)
    assert response.status_code in (401, 403), response.text


def test_login_rejects_invalid_credentials(session, base_url):
    response = session.post(
        f"{base_url}/auth/login",
        json={"email": "nobody@example.com", "password": "wrong-password"},
        timeout=10,
    )
    assert response.status_code in (400, 401, 422), response.text


def test_authenticated_profile_is_accessible(session, base_url, auth_headers):
    response = session.get(f"{base_url}/auth/me", headers=auth_headers, timeout=10)
    assert response.status_code == 200, response.text
    assert response.json()


def test_unknown_route_returns_404(session, base_url):
    response = session.get(f"{base_url}/this-route-does-not-exist", timeout=10)
    assert response.status_code == 404

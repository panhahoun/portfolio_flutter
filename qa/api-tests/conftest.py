import os

import pytest
import requests


BASE_URL = os.getenv("BASE_URL", "http://localhost:8000").rstrip("/")
API_EMAIL = os.getenv("API_EMAIL")
API_PASSWORD = os.getenv("API_PASSWORD")
TIMEOUT = float(os.getenv("API_TIMEOUT", "10"))


@pytest.fixture(scope="session")
def base_url() -> str:
    return BASE_URL


@pytest.fixture(scope="session", autouse=True)
def require_reachable(base_url: str) -> None:
    """Skip the whole suite when no environment is running instead of failing."""
    try:
        requests.get(base_url, timeout=3)
    except requests.RequestException:
        pytest.skip(
            f"API not reachable at {base_url}; set BASE_URL to a running environment."
        )


@pytest.fixture(scope="session")
def session() -> requests.Session:
    s = requests.Session()
    s.headers.update({"Accept": "application/json"})
    return s


@pytest.fixture(scope="session")
def auth_headers(session: requests.Session) -> dict[str, str]:
    if not (API_EMAIL and API_PASSWORD):
        pytest.skip("Set API_EMAIL and API_PASSWORD to run authenticated tests.")
    response = session.post(
        f"{BASE_URL}/auth/login",
        json={"email": API_EMAIL, "password": API_PASSWORD},
        timeout=TIMEOUT,
    )
    assert response.status_code == 200, response.text
    token = response.json().get("access_token") or response.json().get("token")
    assert token, f"No access token in response: {response.text}"
    return {"Authorization": f"Bearer {token}"}

# API Smoke Tests (pytest + requests)

A small, read-mostly API test suite that is safe to run against any environment.

## Setup

```bash
python -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
```

## Run

```bash
# Public tests only
BASE_URL=https://your-api.example.com pytest -v

# Include authenticated tests
BASE_URL=https://your-api.example.com \
API_EMAIL=test@example.com \
API_PASSWORD=secret \
pytest -v
```

If `BASE_URL` is not reachable, the suite **skips** instead of failing, so it is safe in CI before an environment is up.

## Endpoints used

These are the endpoints exercised by the suite. Adjust them to match your API:

| Method | Path | Purpose |
|---|---|---|
| GET | `/health` | Liveness |
| GET | `/products` | Public catalog + pagination |
| GET | `/cart` | Must reject anonymous users |
| POST | `/auth/login` | Must reject invalid credentials |
| GET | `/auth/me` | Must authorize a valid token |

## Design choices
- Session-scoped `requests.Session` for connection reuse.
- Credentials come from environment variables, never hard-coded.
- Negative tests assert status codes, not just "no crash".
- No test creates or deletes data by default, so it is safe to re-run.

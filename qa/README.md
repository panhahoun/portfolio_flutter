# QA Testing Portfolio — Houn Panha

A small, practical QA portfolio showing how I plan, design, execute, and automate tests for mobile and API products. It is based on my own Flutter + FastAPI projects, so there is no confidential or employer data here.

## What is inside

| Folder / file | What it demonstrates |
|---|---|
| `test-plan.md` | Test strategy, scope, environments, entry/exit criteria, risks |
| `test-cases.md` | 20+ structured test cases (functional, regression, negative, cross-device) |
| `bug-reports.md` | 5 well-formed defect reports (severity, steps, expected vs actual) |
| `api-tests/` | Automated API smoke tests with Python + `pytest` + `requests` |
| `postman/` | Postman collection + environment for manual API testing |
| `TESTING_CHECKLIST.md` | Reusable release / regression checklist |

## Skills demonstrated
- Test planning and test-case design (positive, negative, boundary, regression)
- Manual functional testing on Android, iOS, and web
- API testing (REST, auth, status codes, schema checks) with Postman and pytest
- Defect reporting and reproduction
- Automated regression checks
- Clear written communication with developers

## How to run the API tests

```bash
cd api-tests
python -m venv .venv && source .venv/bin/activate
pip install -r requirements.txt

# Point at any running environment (defaults to http://localhost:8000)
BASE_URL=https://your-api.example.com pytest -v
```

The suite skips gracefully if the target environment is not reachable, so it is safe to run in CI before an environment is up. Set `API_EMAIL` and `API_PASSWORD` to also run the authenticated tests.

## Viewing the Postman collection
1. Open Postman → Import → `postman/QA-Smoke-Collection.json`.
2. Select the `Local` environment and set `baseUrl`.
3. Run the **Smoke** folder with the Collection Runner.

## Notes
- These artifacts are templates filled with realistic examples from the Cosmetic Store and Fashion apps.
- The numbers in `test-cases.md` / `bug-reports.md` reflect a sample test cycle and are meant to show method, not to claim a production release.

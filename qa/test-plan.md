# Test Plan — Cosmetic Store Mobile App + API

**Version:** 1.0
**Author:** Houn Panha
**Product under test:** Cosmetic Store (Flutter mobile app) and its FastAPI backend
**Test cycle:** Release candidate smoke + regression
**Status:** Sample QA artifact

---

## 1. Objective

Verify that the Cosmetic Store app is functionally correct, usable, and stable across Android, iOS, and web, and that the Flutter client behaves correctly against the FastAPI backend for authentication, catalog, cart, checkout, and order history.

## 2. Scope

### In scope
- Registration, login, logout, session expiry.
- Product catalog: list, search, category filter, sort, product detail, variants.
- Cart: add, update quantity, remove, persistence across sessions.
- Wishlist / favorites.
- Checkout: address, payment method, order placement.
- Order history and order status display.
- API contract: status codes, auth, error messages, schema shape.
- Bilingual UI (English / Khmer) and dark/light mode.
- Basic performance and network-failure behavior.

### Out of scope
- Real payment gateway settlement (payment is mocked / KHQR-ready only).
- Load and stress testing at production scale.
- App store review and release signing.
- Security penetration testing.

## 3. Test approach

| Type | Method | Tooling |
|---|---|---|
| Functional | Manual, scripted test cases | Test cases in `test-cases.md` |
| Regression | Re-run critical-path suite each build | Test cases + checklist |
| API | Manual + automated | Postman, pytest |
| Cross-device | Android emulator + physical Android + iOS simulator | Flutter / Android Studio / Xcode |
| Localization | Switch EN ↔ KH on every screen | Manual |
| Negative / boundary | Invalid input, empty states, network loss | Manual |
| Automation | API smoke and regression | `api-tests/` |

## 4. Environments

| Environment | Purpose | Notes |
|---|---|---|
| Local | Development testing | Backend `localhost:8000`, Flutter debug build |
| Staging / Render | Release-candidate testing | Deployed FastAPI + PostgreSQL |
| Devices | Compatibility | Android 12+, iOS 16+, Chrome/Safari on web |

Test data: a dedicated test account and test products. No real customer or payment data is used.

## 5. Entry criteria
- Build installs and launches on all target platforms.
- Backend health endpoint returns `200`.
- Test account and seed data are available.
- Test cases for the changed feature are reviewed.

## 6. Exit criteria
- 100% of critical and high-priority test cases executed.
- No open Critical or High defects.
- Medium defects triaged and accepted or fixed.
- API smoke suite passes.
- Regression checklist completed.

## 7. Risk assessment

| Risk | Likelihood | Impact | Mitigation |
|---|---|---|---|
| Payment is mock-only | High | Medium | Mark payment tests as out of scope; verify UI states only |
| iOS simulator differs from device | Medium | Medium | Run a physical-device pass on key flows |
| Khmer text overflow | Medium | Medium | Test long Khmer strings on small screens |
| Network failure during checkout | Medium | High | Test airplane mode and slow network |
| Duplicate order creation on retry | Low | High | Verify idempotency of order placement |

## 8. Deliverables
- This test plan.
- Test case suite and execution results.
- Defect reports.
- API automated test results.
- Release recommendation.

## 9. Schedule (sample, 1 sprint)
| Day | Activity |
|---|---|
| 1 | Review requirements, write/update test cases |
| 2–3 | Functional testing, API smoke |
| 4 | Regression + cross-device |
| 5 | Retest fixes, summarize, release recommendation |

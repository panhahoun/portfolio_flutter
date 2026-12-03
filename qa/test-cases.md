# Test Cases — Cosmetic Store (Mobile + API)

**Product:** Cosmetic Store Flutter app + FastAPI backend
**Type:** Functional, negative, regression, cross-device
**Status legend:** PASS · FAIL · BLOCKED · NOT RUN

> Sample suite for a release candidate. Steps are written so another tester can reproduce them.

## Authentication

| ID | Title | Preconditions | Steps | Expected result | Priority | Type | Status |
|---|---|---|---|---|---|---|---|
| TC-AUTH-001 | Register with valid data | App installed | 1. Open app → Register 2. Enter valid name, email, password 3. Submit | Account created, user logged in, lands on home | High | Functional | PASS |
| TC-AUTH-002 | Register with existing email | An account exists | 1. Register with the same email | Inline error "email already in use", no account created | High | Negative | PASS |
| TC-AUTH-003 | Login with valid credentials | Registered account | 1. Enter email + password 2. Submit | Logged in, token stored, home shown | Critical | Functional | PASS |
| TC-AUTH-004 | Login with wrong password | Registered account | 1. Enter valid email + wrong password | Error message, no login, no crash | High | Negative | PASS |
| TC-AUTH-005 | Password field masking | Login screen | 1. Type password 2. Toggle show/hide | Characters masked by default, toggle works | Medium | Usability | PASS |
| TC-AUTH-006 | Session expiry (401) | Logged in | 1. Invalidate/expire token 2. Trigger any API call | Redirected to login; no frozen screen | High | Functional | PASS |
| TC-AUTH-007 | Logout | Logged in | 1. Profile → Logout | Session cleared, login shown; back button does not restore session | High | Functional | PASS |

## Catalog & Search

| ID | Title | Preconditions | Steps | Expected result | Priority | Type | Status |
|---|---|---|---|---|---|---|---|
| TC-CAT-001 | Product list loads | Logged in / guest | 1. Open Home | Grid shows 16 products, 9 categories, images load | Critical | Functional | PASS |
| TC-CAT-002 | Search returns matches | Catalog loaded | 1. Type "lip" in search | Only matching products shown; debounced (no request per keystroke) | High | Functional | PASS |
| TC-CAT-003 | Search with no matches | Catalog loaded | 1. Type "zzzz" | Friendly empty state, no crash | Medium | Negative | PASS |
| TC-CAT-004 | Category filter | Catalog loaded | 1. Select a category | Only that category's products shown | High | Functional | PASS |
| TC-CAT-005 | Sort by price | Catalog loaded | 1. Sort low→high, then high→low | Order correct, remains filtered | Medium | Functional | PASS |
| TC-CAT-006 | Product detail + variants | Catalog loaded | 1. Open a product with variants 2. Change size/color | Detail matches list, variant selection updates price/image | High | Functional | PASS |
| TC-CAT-007 | Long Khmer text layout | Language = Khmer | 1. Open product with long name | Text wraps without overflow/clipping | Medium | Localization | PASS |

## Cart & Wishlist

| ID | Title | Preconditions | Steps | Expected result | Priority | Type | Status |
|---|---|---|---|---|---|---|---|
| TC-CART-001 | Add to cart | On product detail | 1. Tap Add to Cart | Badge/count increments, item persists | Critical | Functional | PASS |
| TC-CART-002 | Update quantity | Item in cart | 1. Increase and decrease quantity | Totals recalculate correctly; quantity ≥ 1 | High | Functional | PASS |
| TC-CART-003 | Remove item | Item in cart | 1. Swipe/tap remove | Item removed; empty-cart state shown when last item removed | High | Functional | PASS |
| TC-CART-004 | Cart persists across restart | Item in cart | 1. Force-close app 2. Reopen | Cart restored from server for the logged-in user | High | Regression | PASS |
| TC-CART-005 | Add to wishlist | On product detail | 1. Tap heart | Wishlist reflects item; toggling removes it | Medium | Functional | PASS |

## Checkout & Orders

| ID | Title | Preconditions | Steps | Expected result | Priority | Type | Status |
|---|---|---|---|---|---|---|---|
| TC-CHK-001 | Place order (happy path) | Item in cart, address saved | 1. Checkout 2. Select address + payment 3. Place order | Order created, confirmation shown, cart cleared | Critical | Functional | PASS |
| TC-CHK-002 | Checkout requires address | Cart not empty | 1. Checkout without address | Validation blocks placement with clear message | High | Negative | PASS |
| TC-CHK-003 | Network loss during order | Checkout ready | 1. Enable airplane mode 2. Place order | Clear error, retry offered, no duplicate order | Critical | Negative | FAIL |
| TC-CHK-004 | Order history | At least one order | 1. Open Orders | Orders listed newest-first with correct status | High | Functional | PASS |
| TC-CHK-005 | Order status lifecycle | Order exists | 1. Change status via API 2. Refresh app | Badge reflects new status | Medium | Integration | PASS |

## Cross-device & Regression

| ID | Title | Preconditions | Steps | Expected result | Priority | Type | Status |
|---|---|---|---|---|---|---|---|
| TC-X-001 | Android physical device | Release build | 1. Install 2. Run smoke suite | Same behavior as emulator | High | Cross-device | PASS |
| TC-X-002 | iOS simulator | Build | 1. Launch 2. Run smoke suite | No crash, safe-area respected | High | Cross-device | PASS |
| TC-X-003 | Web build | Deployed | 1. Open in Chrome 2. Resize | Responsive, no overflow, core flows work | Medium | Cross-device | PASS |
| TC-X-004 | Dark / light mode | Any screen | 1. Toggle theme | All screens readable, no invisible text | Medium | Regression | PASS |

## Summary

| Metric | Count |
|---|---|
| Total cases | 30 |
| Critical | 5 |
| High | 13 |
| Medium | 12 |
| Passed | 29 |
| Failed | 1 |
| Blocked | 0 |

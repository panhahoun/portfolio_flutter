# Bug Reports — Cosmetic Store (Sample)

These are realistic sample defects written in a standard, developer-friendly format. Evidence fields are placeholders you can replace with screenshots/logs.

**Severity vs priority:** severity = impact on the product; priority = how urgently to fix.

---

## BUG-001 — Duplicate order created when retrying after timeout

| Field | Value |
|---|---|
| Severity | Critical |
| Priority | P0 |
| Component | Checkout / Orders API |
| Environment | Staging · FastAPI · Flutter Android 13 |
| Reproducibility | 3/3 |

**Preconditions:** Test account with one item in cart; unstable network.

**Steps to reproduce**
1. Go to Checkout and place an order.
2. Force the network to drop the response after the request is sent (e.g., proxy timeout).
3. Tap **Retry** / place the order again.

**Expected:** Exactly one order is created. Retry is idempotent.
**Actual:** Two identical orders are created and the cart total is charged twice in the order list.

**Evidence:** Network log showing two `POST /orders` 201 responses; order list screenshot.
**Suggested fix:** Accept and enforce an `Idempotency-Key` header on order creation; dedupe server-side.
**Status:** Open

---

## BUG-002 — Session not cleared after logout

| Field | Value |
|---|---|
| Severity | High |
| Priority | P1 |
| Component | Auth / Session |
| Environment | Staging · Flutter iOS 17 simulator |
| Reproducibility | 2/2 |

**Preconditions:** Logged-in user.

**Steps to reproduce**
1. Log out from Profile.
2. Close the app completely and reopen.
3. Use the OS back gesture / restore state.

**Expected:** Login screen shown; no authenticated data accessible.
**Actual:** Previous authenticated screen is briefly visible and a cached token allows data to load.

**Evidence:** Screen recording; secure-storage inspection showing token still present.
**Suggested fix:** Clear secure storage and in-memory user state on logout; invalidate refresh token server-side.
**Status:** Fixed — retest pending

---

## BUG-003 — Quantity can be set to 0

| Field | Value |
|---|---|
| Severity | Medium |
| Priority | P2 |
| Component | Cart |
| Environment | Local · Flutter Android emulator |
| Reproducibility | 5/5 |

**Steps to reproduce**
1. Add a product to cart.
2. Press the decrease (−) control until quantity reaches 1.
3. Press decrease once more.

**Expected:** Either the item is removed with confirmation, or the minimum is enforced at 1.
**Actual:** Quantity displays `0` and the line total becomes 0 while the item row remains.
**Evidence:** Screenshot of cart with qty 0.
**Status:** Open

---

## BUG-004 — Khmer text clipped on small screens

| Field | Value |
|---|---|
| Severity | Medium |
| Priority | P2 |
| Component | UI / Localization |
| Environment | Release build · Android small screen (5.0") |
| Reproducibility | 4/4 |

**Steps to reproduce**
1. Set language to Khmer.
2. Open a product with a long name.
3. Observe product card on a small device.

**Expected:** Text wraps to multiple lines with no clipping.
**Actual:** Khmer text is cut off with an ellipsis and the price is pushed out of view.
**Evidence:** Before/after screenshots.
**Status:** Open

---

## BUG-005 — Empty search shows spinner forever

| Field | Value |
|---|---|
| Severity | Low |
| Priority | P3 |
| Component | Catalog / Search |
| Environment | Staging · Flutter Web (Chrome) |
| Reproducibility | 2/5 (intermittent) |

**Steps to reproduce**
1. Type a search term with no results.
2. Clear the field quickly and type a second term.

**Expected:** Empty state appears, then results for the second term.
**Actual:** Loading spinner remains; a manual refresh is required.
**Evidence:** Console log showing the first request resolving after the second.
**Suggested fix:** Cancel or ignore stale responses (request sequencing / debounce guard).
**Status:** Open

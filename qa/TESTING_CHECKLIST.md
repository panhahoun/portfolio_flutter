# Release / Regression Checklist

Reusable checklist for a mobile + API release candidate. Copy this into each release ticket.

## Build
- [ ] Build installs and launches on Android
- [ ] Build installs and launches on iOS
- [ ] Web build deploys and loads
- [ ] Backend health endpoint returns `200`
- [ ] Database migrations applied

## Authentication
- [ ] Register with valid / invalid / duplicate email
- [ ] Login valid / invalid / empty
- [ ] Logout clears session; back button cannot restore it
- [ ] Expired token redirects to login without a frozen screen
- [ ] Password masking and show/hide

## Catalog
- [ ] Product list loads with images
- [ ] Search (match, no-match, debounce)
- [ ] Category filter and sort
- [ ] Product detail + variant selection
- [ ] Long Khmer strings wrap correctly

## Cart & Checkout
- [ ] Add / update / remove item
- [ ] Cart persists across app restart
- [ ] Empty-cart state
- [ ] Checkout validation (address, payment)
- [ ] Place order; cart clears
- [ ] Network loss during checkout: clear error, retry, no duplicate order

## Orders
- [ ] Order history newest-first
- [ ] Status reflects backend state
- [ ] Order detail totals correct

## Cross-cutting
- [ ] Dark and light mode readable on all screens
- [ ] EN/KH switch updates every screen
- [ ] Loading, empty, and error states covered
- [ ] No crash on rapid navigation
- [ ] API smoke suite passes

## API
- [ ] Auth endpoints return correct status codes
- [ ] Unauthorized requests return `401`
- [ ] Forbidden requests return `403`
- [ ] Validation errors return `4xx` with a useful message
- [ ] Response schema matches the contract
- [ ] Idempotency on order creation

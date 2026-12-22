# QR System

## How It Works

### QR Generation (after RSVP)
1. Guest submits RSVP
2. System generates a unique `qr_token` (UUID or signed JWT)
3. QR code encodes: `{ guestId, token, name }`
4. QR displayed on screen with download button
5. Guest saves QR image to phone gallery

### QR Content Format
```json
{
  "g": "M7Jn4C",
  "t": "a1b2c3d4-e5f6-7890",
  "n": "Marlon Daniel Casin"
}
```
- `g` = guest ID (short, for lookup)
- `t` = token (for verification, prevents fake QRs)
- `n` = name (for quick display even before DB lookup)

### QR Scanning (at venue)
1. Coordinator opens scanner page on phone
2. Points camera at guest's QR
3. Decodes JSON → looks up guest in DB (or local cache if offline)
4. Verifies token matches
5. Shows guest card with check-in button

---

## Libraries
- **Generation:** [qrcode.js](https://cdnjs.cloudflare.com/ajax/libs/qrcodejs/1.0.0/qrcode.min.js) — generates QR as canvas/image
- **Scanning:** [html5-qrcode](https://cdn.jsdelivr.net/npm/html5-qrcode@2.3.8/html5-qrcode.min.js) — camera-based scanner

---

## Security Considerations
- Token prevents someone from guessing a guest ID and making a fake QR
- Token is generated server-side (Supabase function or on insert)
- Scanner verifies token against DB before allowing check-in
- Each QR can only check in once (prevent duplicate scans)

---

## Download Options
- **PNG image** — universal, works everywhere
- **Future:** Apple Wallet pass (.pkpass) / Google Wallet — fancier but more effort

---

## See Also
- [[Phase 1 — Build Plan]] — Build order
- [[Offline Strategy]] — How scanning works without internet

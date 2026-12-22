# RSVP System

## Current State
Simple HTML form inside `invitation.html` with three fields:
- **Full Name** — Auto-filled and readonly when guest ID is present (bold, full opacity, gold-tinted background)
- **Will you attend?** — Dropdown: "Joyfully Accept" / "Respectfully Decline"
- **Message (optional)** — Textarea

### Form Behavior
- On submit, shows a success message: "Your RSVP has been received."
- No backend connected yet — form submission needs a handler

---

## Planned: Full RSVP + QR System

### Flow
1. Guest opens personalized link (`/invitation/{guestId}`)
2. Guest fills out RSVP form and submits
3. System saves response + generates a **QR code**
4. Guest can **download the QR code** (save to phone gallery)
5. At the venue, coordination team **scans QR** to check guest in
6. Dashboard shows real-time attendance tracking

### Backend Needs
- [ ] RSVP submission endpoint (save to database)
- [ ] QR code generation (encode guest ID + RSVP confirmation)
- [ ] QR download option (PNG/SVG, post-submit)
- [ ] Venue scanner app/page (camera → decode QR → mark attended)
- [ ] Admin dashboard (RSVP status, attendance tracking)

### Integration Options
- **Gmail integration** — Originally planned to send RSVP to Gmail (noted for later)
- **Database** — Guest list + RSVP responses + attendance status
- **Real-time tracking** — Live count of confirmed / declined / pending / checked-in

---

## See Also
- [[Overview]] — Full invitation feature list
- [[Guest Management]] — QR codes, venue check-in

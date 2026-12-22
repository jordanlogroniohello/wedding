# Guest Management

## Current State
- Guest data stored in `guest-list.csv` (82 guests)
- Loaded at runtime via `fetch()` — edit CSV and changes reflect immediately
- Each guest has: Full Name, ID, Display Name, Table, Category

### Guest Categories
| Category | Code | Count | Card Color |
|---|---|---|---|
| Immediate Family | `f` | 5 | Green |
| Principal Sponsor | `ps` | 22 | Blue (Ninong) / Pink (Ninang) |
| Entourage | `e` | 28 | Green |
| Guest | `g` | 27 | Brown/Gold |

### Personalized Links
Each guest gets a unique URL:
```
/theweddingofangelicaandjordan/invitation/{guestId}
```
- Floral cover shows guest's display name
- Card background color changes per category
- RSVP form pre-fills their full name (readonly)

---

## Planned: QR Code System

### After RSVP Submission
1. Generate QR code containing guest ID + confirmation data
2. Show QR on screen with **download button**
3. Guest saves QR to phone for venue day

### At the Venue
1. Coordination team uses a **scanner page** (phone camera)
2. Scan guest's QR → look up in database
3. Mark guest as **checked in**
4. Show guest info: name, table number, category

### Innovation Ideas
- **Real-time dashboard** — Big screen at reception showing check-in count
- **Table assignment** — QR scan shows table number, guides guest
- **Digital guestbook** — Message from RSVP displayed on screen
- **SMS/notification** — Auto-notify couple when key guests arrive
- **Plus-one tracking** — If allowed, track companion names

---

## See Also
- [[RSVP System]] — Form and submission flow
- [[Overview]] — Full invitation feature list

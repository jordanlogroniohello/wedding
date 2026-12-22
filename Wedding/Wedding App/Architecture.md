# Wedding App — Architecture Plan

## Vision
A complete wedding guest management system — from invitation to venue check-in. Built for Angelica & Jordan's wedding first, then productized for other couples.

---

## Guest Journey Flow
```
INVITE → RSVP → QR CODE → VENUE CHECK-IN → SOUVENIR → THANK YOU
```

---

## Three User Roles

### 1. Guest
- Opens personalized invitation link
- Submits RSVP (accept/decline, message)
- Receives QR ticket — download as image or save to phone
- Shows QR at venue entrance

### 2. Coordinator (Wedding Day Staff)
- Scans guest QR at entrance → sees guest info
- One-tap "Checked In" + "Souvenir Given"
- Search by name (for guests who forgot QR)
- Works offline (PWA) — syncs when back online

### 3. Couple / Admin
- Manage guest list (add/edit/remove, import CSV)
- Track RSVPs in real-time
- Assign tables
- View dashboard (confirmed / arrived / pending / no-show)
- Export reports (caterer head count, souvenir count)

---

## Tech Stack

| Layer | Tool | Why |
|---|---|---|
| Database + Auth | Supabase (free tier) | Realtime, row-level security, 500MB free |
| Frontend | Vanilla JS (→ SvelteKit for Phase 2) | No build step, fast to ship |
| QR Generation | qrcode.js (client-side) | No server needed |
| QR Scanner | html5-qrcode | Phone camera, no app install |
| Hosting | Cloudflare Pages | Already set up |
| Offline | PWA + Service Worker | Scanner must work without wifi |

---

## Database Schema (Supabase)

### `events` (for multi-wedding support later)
| Column | Type | Notes |
|---|---|---|
| id | uuid | Primary key |
| couple_names | text | "Angelica & Jordan" |
| wedding_date | date | 2026-11-27 |
| venue | text | |
| created_at | timestamp | |

### `guests`
| Column | Type | Notes |
|---|---|---|
| id | uuid | Primary key |
| event_id | uuid | FK → events |
| guest_id | text | Short ID (e.g. "M7Jn4C") |
| full_name | text | "Marlon Daniel Casin" |
| display_name | text | Name shown on invitation |
| category | text | ps, e, f, g |
| table_number | text | "VIP", "1", "2", etc. |
| head_count | int | Default 1 |
| created_at | timestamp | |

### `rsvps`
| Column | Type | Notes |
|---|---|---|
| id | uuid | Primary key |
| guest_id | uuid | FK → guests |
| attending | boolean | Yes/No |
| message | text | Optional note |
| qr_token | text | Unique token embedded in QR |
| submitted_at | timestamp | |

### `checkins`
| Column | Type | Notes |
|---|---|---|
| id | uuid | Primary key |
| guest_id | uuid | FK → guests |
| checked_in_at | timestamp | When scanned |
| checked_in_by | text | Coordinator name |
| souvenir_given | boolean | Default false |
| souvenir_given_at | timestamp | |

---

## Pages to Build

### Guest-Facing
1. **Invitation** — existing `invitation.html` (update RSVP form to POST to Supabase)
2. **QR Ticket** — shown after RSVP submit, with download button

### Coordinator (PWA)
3. **Scanner** — camera-based QR scan → guest info card → check-in button
4. **Guest Search** — search by name, filter by status
5. **Guest List** — full list, color-coded (confirmed/arrived/pending)

### Admin
6. **Dashboard** — real-time stats, charts
7. **Guest Manager** — CRUD, CSV import/export
8. **Table Assignment** — drag-and-drop or dropdown

---

## See Also
- [[Phase 1 — Build Plan]] — What to build first
- [[QR System]] — QR generation and scanning details
- [[Offline Strategy]] — PWA and service worker plan

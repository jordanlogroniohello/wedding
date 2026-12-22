# Phase 1 — Build Plan

**Goal:** Working system for Angelica & Jordan's wedding (Nov 27, 2026)

---

## Step 1: Supabase Setup
- [ ] Create Supabase account (sign in with GitHub)
- [ ] Create project (region: Singapore for PH latency)
- [ ] Create tables: `events`, `guests`, `rsvps`, `checkins`
- [ ] Import guest-list.csv into `guests` table
- [ ] Set up Row Level Security (RLS) policies

## Step 2: RSVP Backend
- [ ] Update invitation.html RSVP form to POST to Supabase
- [ ] Save response to `rsvps` table
- [ ] Generate unique `qr_token` per RSVP
- [ ] Show QR code after submit (using qrcode.js)
- [ ] Add "Download QR" button (save as PNG)
- [ ] Update success message with QR

## Step 3: Coordinator Scanner (PWA)
- [ ] Create `coordinator.html` — single page app
- [ ] Camera scanner using html5-qrcode
- [ ] On scan: decode QR → look up guest → show info card
- [ ] Info card shows: name, category, table, head count, RSVP status
- [ ] "Check In" button → writes to `checkins` table
- [ ] "Souvenir Given" toggle
- [ ] Search fallback (text input, search by name)
- [ ] PWA manifest + service worker for offline
- [ ] Cache guest list locally for offline scanning

## Step 4: Dashboard
- [ ] Create `dashboard.html`
- [ ] Real-time counters: Total / Confirmed / Declined / Pending / Arrived
- [ ] Guest list with status badges
- [ ] Filter by category (PS, Entourage, Family, Guest)
- [ ] Supabase realtime subscription for live updates

## Step 5: PWA + Offline
- [ ] Service worker: cache scanner page + guest data
- [ ] Offline scan: match QR against cached guest list
- [ ] Queue check-ins locally when offline
- [ ] Sync queued check-ins when back online
- [ ] "Install App" prompt for coordinators

---

## Priority Order
1. RSVP + QR (guests need this first)
2. Scanner + offline (critical for wedding day)
3. Dashboard (nice-to-have, can check Supabase directly as fallback)

---

## Timeline Estimate
| Step | Effort |
|---|---|
| Supabase setup | 1 session |
| RSVP backend + QR | 1-2 sessions |
| Coordinator scanner | 2-3 sessions |
| Dashboard | 1-2 sessions |
| PWA + offline | 1 session |
| Testing + polish | 1-2 sessions |

---

## See Also
- [[Architecture]] — Full system design
- [[QR System]] — QR generation and scanning details
- [[Offline Strategy]] — PWA and service worker plan

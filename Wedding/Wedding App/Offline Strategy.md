# Offline Strategy (PWA)

## Why Offline Matters
- Venue wifi is unreliable (churches, banquet halls)
- Scanning must not fail on wedding day
- Coordinators need it to "just work"

---

## How It Works

### Service Worker Caches:
- Scanner page (HTML/CSS/JS)
- html5-qrcode library
- Guest list data (JSON snapshot from Supabase)

### Offline Scan Flow:
1. Scanner decodes QR → gets guest ID + token
2. Looks up in **locally cached** guest list
3. Verifies token matches
4. Shows guest info → coordinator taps "Check In"
5. Check-in saved to **IndexedDB queue**
6. When online again → queue syncs to Supabase

### Sync Strategy:
- On app open: fetch latest guest list from Supabase, cache it
- On reconnect: push all queued check-ins
- Conflict resolution: if already checked in on server, skip (idempotent)

---

## PWA Setup
```
coordinator.html     ← main scanner app
manifest.json        ← app name, icon, theme color
sw.js                ← service worker (cache + offline queue)
```

### manifest.json essentials:
- `name`: "Wedding Coordinator"
- `short_name`: "Coordinator"
- `start_url`: "/coordinator.html"
- `display`: "standalone"
- `theme_color`: "#2d5a42" (wedding green)
- `icons`: wedding monogram at 192px and 512px

### Install prompt:
- Coordinators visit the page → browser shows "Add to Home Screen"
- App opens fullscreen, looks like a native app

---

## See Also
- [[QR System]] — What the scanner decodes
- [[Phase 1 — Build Plan]] — Build order

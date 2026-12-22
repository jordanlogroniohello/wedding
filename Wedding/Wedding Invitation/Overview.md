# Wedding Invitation (E-Invitation)

## Summary
Single-page web invitation with personalized guest links, animated cover, and full wedding details. The main deliverable of the wedding website.

## File
- `theweddingofangelicaandjordan/invitation.html` — Single-file app (~2,800 lines, all HTML/CSS/JS inline)

## Live URL
- Base: `https://jordanlogroniohello.github.io/wedding/theweddingofangelicaandjordan/invitation.html`
- Guest link: `.../invitation/{guestId}` (e.g. `/invitation/M7Jn4C`)
- Cloudflare clean URL rewriting via `_redirects`

---

## Sections (in order)
1. **Preloader** — Progress bar while critical images load
2. **Floral Cover** — Tap-to-open screen with animated petals (green + golden floral), monogram, guest name, card background color per category
3. **Navigation** — Sticky top nav with section links
4. **Hero** — Full-width prenup photo with couple names
5. **Intro** — Names + live countdown timer to Nov 27, 2026
6. **Photo Section** — Prenup feature photo (prenup-13)
7. **Our Story** — Anniversary story (together since Nov 6, 2016)
8. **Marquee Photo Gallery** — Auto-scrolling prenup photo strips + CTA cards (Prenup Album & Save the Date Video)
9. **Entourage** — Full wedding party listing (Principal Sponsors, Best Man, Maid of Honor, Groomsmen, Bridesmaids, etc.)
10. **When & Where** — Ceremony (San Antonio de Padua) + Reception (D'Banquet) with golden floral accents
11. **Wedding Timeline** — 10-item visual timeline (6 AM Photo Shoot → 5 PM Send-Off)
12. **Semi-Plugged Ceremony** — Photo etiquette notice (white background)
13. **Dress Code** — Color swatches with labels
14. **Gifts & Wishes** — Gift guidance
15. **FAQ** — Expandable accordion (parking, plus-ones, attire, kids)
16. **RSVP** — Form with name, attendance, message
17. **Footer** — Hashtags and date

---

## Guest ID System
- Guest data loaded from `guest-list.csv` at runtime via `fetch()`
- CSV columns: `Full Name, ID, Display Name, Table, Category`
- Category codes: `ps` (Principal Sponsor), `e` (Entourage), `f` (Immediate Family), `g` (Guest)

### Card Background Colors (Floral Cover)
| Category | Class | Color |
|---|---|---|
| Ninong (ps) | `card-bg-ninong` | Blue gradient |
| Ninang (ps) | `card-bg-ninang` | Pink gradient |
| Entourage (e) | `card-bg-entourage` | Green gradient |
| Family (f) | `card-bg-entourage` | Green gradient |
| Guest (g) | `card-bg-guest` | Brown/gold gradient |
| No ID (default) | `card-bg-entourage` | Green gradient |

### URL Routing
- Cloudflare: `_redirects` file rewrites `/invitation/*` → `invitation.html` with 200 status
- Local dev: Custom Python server (`server.py`) with URL rewriting on port 8000

---

## Key Features
- **Background music** — Plays on tap-to-open (user gesture), toggle button bottom-right
- **Lightbox** — Swipe left/right on mobile, arrow keys on desktop
- **CTA animations** — Gold border pulse, shimmer button, subtle bounce
- **Save the Date** — "Coming Soon" toast (video not yet ready)
- **Prenup gallery** — Sequential column fill layout, cache-busted URLs (`?v=2`)
- **Golden floral accents** — `floral-accent.png` on sections + animated petals on cover
- **Countdown timer** — Live days/hours/minutes/seconds to wedding date
- **RSVP form** — Pre-fills guest name (readonly, bold) when guest ID is present

---

## Assets
- `watercolor-bg.png` — Cover background
- `floral-hero.png` — Green floral decoration
- `floral-accent.png` — Golden floral accent
- `monogram.png` — Couple's monogram
- `favicon-32.png`, `apple-touch-icon.png` — Favicon
- `assets/bg-music.mp3` — Background music
- `assets/sticker-jordan.png`, `assets/sticker-angelica.png` — Chibi stickers
- `prenup-photos/` — Prenup photo gallery images
- `guest-list.csv` — Guest data source

---

## See Also
- [[RSVP System]] — Current form + future plans
- [[Guest Management]] — CSV, QR codes, tracking

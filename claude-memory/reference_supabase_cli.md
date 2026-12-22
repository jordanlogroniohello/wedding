---
name: reference-supabase-cli
description: "Supabase CLI is linked and logged in; run SQL directly with `supabase db query --linked` from repo root"
metadata:
  node_type: memory
  type: reference
  originSessionId: 1f83f0c1-4216-468c-8498-ca0ef9b7d381
  modified: 2026-11-25T13:27:59.930Z
---

Repo root `/Users/jordanlogronio/wedding` has the Supabase CLI linked to project `twcynoszygedohyoqftu` (wedding DB). The user ran `supabase login` on 2026-11-25, so `supabase db query --linked "<sql>"` or `-f file.sql` works for guest-table updates. No need to hand the user SQL to paste anymore.

- Admin functions and private `guest_notes` table come from `supabase/admin-setup.sql`, which is safe to re-run.
- Never change existing `guest_id`s, because the invitation links are already sent.
- Confirm with the user before bulk changes to real guests.
- If you get AccessTokenRequiredError, ask the user to run `! supabase login`.

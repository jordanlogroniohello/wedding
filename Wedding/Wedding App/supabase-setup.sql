-- Wedding App — Supabase Database Setup
-- Run this in: Supabase Dashboard → SQL Editor → New Query → Paste → Run

-- 1. GUESTS TABLE
create table guests (
  id uuid default gen_random_uuid() primary key,
  guest_id text unique not null,
  full_name text not null,
  display_name text not null,
  category text not null check (category in ('ps', 'e', 'f', 'g')),
  table_number text,
  head_count int default 1,
  created_at timestamptz default now()
);

-- 2. RSVPS TABLE
create table rsvps (
  id uuid default gen_random_uuid() primary key,
  guest_id uuid references guests(id) on delete cascade,
  attending boolean not null,
  message text,
  qr_token text unique default encode(gen_random_bytes(16), 'hex'),
  submitted_at timestamptz default now()
);

-- 3. CHECKINS TABLE
create table checkins (
  id uuid default gen_random_uuid() primary key,
  guest_id uuid references guests(id) on delete cascade,
  checked_in_at timestamptz default now(),
  checked_in_by text,
  souvenir_given boolean default false,
  souvenir_given_at timestamptz
);

-- 4. ROW LEVEL SECURITY
alter table guests enable row level security;
alter table rsvps enable row level security;
alter table checkins enable row level security;

-- Guests: anyone can read (needed for invitation lookup)
create policy "Public read guests" on guests for select using (true);

-- RSVPs: anyone can insert (guest submitting), anyone can read (for dashboard)
create policy "Public insert rsvps" on rsvps for insert with check (true);
create policy "Public read rsvps" on rsvps for select using (true);

-- Checkins: anyone can insert/read/update (coordinator app)
create policy "Public insert checkins" on checkins for insert with check (true);
create policy "Public read checkins" on checkins for select using (true);
create policy "Public update checkins" on checkins for update using (true);

-- 5. INDEX for fast guest_id lookups
create index idx_guests_guest_id on guests(guest_id);
create index idx_rsvps_guest_id on rsvps(guest_id);

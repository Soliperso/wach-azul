-- Wach/Azul Quiz — initial schema.
-- Data model is frozen (see CLAUDE.md): exactly two tables, RLS enabled here,
-- in the same migration, before any client code touches them.

-- ---------------------------------------------------------------------------
-- quiz_results: one row per completed quiz, keyed to the anonymous auth user.
-- ---------------------------------------------------------------------------
create table quiz_results (
  id                   uuid primary key default gen_random_uuid(),
  anon_user_id         uuid not null,
  language             text not null check (language in ('darja', 'kabyle', 'both')),
  self_rating          int  not null check (self_rating between 0 and 3),
  comprehension_score  int  not null,
  vocab_score          int  not null,
  production_attempted boolean not null,
  final_level          text not null,
  created_at           timestamptz not null default now()
);

alter table quiz_results enable row level security;

-- INSERT: a user (anonymous auth) may only insert rows stamped with their own
-- uid — prevents spoofing results under someone else's identity.
create policy "quiz_results_insert_own"
  on quiz_results
  for insert
  to authenticated
  with check (anon_user_id = auth.uid());

-- SELECT: a user may only read their own results (e.g. to re-render their
-- score card). No cross-user reads from the client.
create policy "quiz_results_select_own"
  on quiz_results
  for select
  to authenticated
  using (anon_user_id = auth.uid());

-- No UPDATE or DELETE policies: quiz results are immutable from the client.

-- ---------------------------------------------------------------------------
-- waitlist: optional email capture after the score card.
-- ---------------------------------------------------------------------------
create table waitlist (
  id          uuid primary key default gen_random_uuid(),
  email       text not null,
  language    text not null,
  final_level text not null,
  created_at  timestamptz not null default now()
);

alter table waitlist enable row level security;

-- INSERT: any authenticated (anonymous-auth) user may add an email.
-- Write-only from the client: no SELECT/UPDATE/DELETE policies, so the email
-- list is never readable or editable by clients — only via Supabase Studio /
-- service role.
create policy "waitlist_insert_authenticated"
  on waitlist
  for insert
  to authenticated
  with check (true);

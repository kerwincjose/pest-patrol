-- 1. Turn on Row Level Security. From now on, nothing is allowed
--    unless a policy below allows it. (Step 2 already did this;
--    running it again is harmless.)
alter table public.high_scores enable row level security;

-- 2. Belt and braces: take away every permission from the public
--    roles, then give back only what a leaderboard needs.
--    "anon" is a visitor who isn't logged in (every player).
--    "authenticated" is a logged-in user (we don't use logins yet).
revoke all on table public.high_scores from anon, authenticated;
grant select on table public.high_scores to anon, authenticated;
grant insert (player_name, score) on table public.high_scores to anon, authenticated;

-- 3. Policy: anyone may read every score.
create policy "Anyone can read high scores"
on public.high_scores
for select
to anon, authenticated
using ( true );

-- 4. Policy: anyone may add a score. The table's rules (name length,
--    score range) still apply to every new row.
create policy "Anyone can add a high score"
on public.high_scores
for insert
to anon, authenticated
with check ( true );

-- There is deliberately NO policy for update or delete.
-- No policy means "not allowed".

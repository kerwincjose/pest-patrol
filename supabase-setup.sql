-- 1. The table: one row per saved score.
create table public.high_scores (
  id bigint generated always as identity primary key,
  player_name text not null,
  score integer not null,
  created_at timestamptz not null default now(),

  -- 2. Rules for what counts as a valid row.
  --    Name: 1 to 20 characters after removing spaces at the start and end.
  constraint player_name_length
    check (char_length(trim(player_name)) between 1 and 20),
  --    Score: within a sane range for one 60-second round.
  constraint score_range
    check (score between 0 and 300)
);

-- 3. Lock the table straight away. Step 3 explains this line.
alter table public.high_scores enable row level security;

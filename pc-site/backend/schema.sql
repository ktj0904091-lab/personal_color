create table if not exists results(
  id text primary key,
  created_at timestamptz not null default now(),
  age int not null, gender text not null,
  lab_raw jsonb not null, lab jsonb not null,
  season text not null, second text, confidence text not null,
  survey_answers jsonb, survey_season text, survey_match text,
  satisfaction int check (satisfaction between 1 and 5),
  ai_text text, ai_generated boolean not null default false
);
create index if not exists results_created_idx on results(created_at);
alter table results enable row level security; -- 백엔드는 service 연결(DATABASE_URL)로 접근

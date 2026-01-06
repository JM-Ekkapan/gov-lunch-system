
-- Users are handled by Supabase Auth
create table if not exists profiles (
  id uuid primary key references auth.users(id),
  role text not null,
  school text,
  created_at timestamptz default now()
);

create table if not exists documents (
  id uuid primary key default gen_random_uuid(),
  title text,
  file_url text,
  status text,
  created_by uuid references auth.users(id),
  created_at timestamptz default now()
);

create table if not exists audit_logs (
  id bigint generated always as identity primary key,
  actor uuid,
  action text,
  entity text,
  created_at timestamptz default now()
);

-- RLS
alter table profiles enable row level security;
alter table documents enable row level security;
alter table audit_logs enable row level security;

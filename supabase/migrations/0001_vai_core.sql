-- V-AI foundation schema. Apply only to a dedicated V-AI Supabase project.
create extension if not exists pgcrypto;

create table if not exists public.agent_tasks (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  prompt text not null check (char_length(prompt) between 1 and 10000),
  language_code text not null default 'auto',
  status text not null default 'pending' check (status in ('pending','awaiting_approval','running','completed','failed','cancelled')),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.agent_approvals (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  task_id uuid references public.agent_tasks(id) on delete cascade,
  action_summary text not null,
  status text not null default 'pending' check (status in ('pending','approved','rejected','expired')),
  created_at timestamptz not null default now(),
  decided_at timestamptz
);

create table if not exists public.audit_events (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  task_id uuid references public.agent_tasks(id) on delete set null,
  event_type text not null,
  details jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now()
);

alter table public.agent_tasks enable row level security;
alter table public.agent_approvals enable row level security;
alter table public.audit_events enable row level security;

create policy "users manage own tasks" on public.agent_tasks
  for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "users view own approvals" on public.agent_approvals
  for select using (auth.uid() = user_id);
create policy "users decide own approvals" on public.agent_approvals
  for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "users view own audit events" on public.audit_events
  for select using (auth.uid() = user_id);

create index if not exists agent_tasks_user_created_idx on public.agent_tasks(user_id, created_at desc);
create index if not exists agent_approvals_user_status_idx on public.agent_approvals(user_id, status);
create index if not exists audit_events_user_created_idx on public.audit_events(user_id, created_at desc);

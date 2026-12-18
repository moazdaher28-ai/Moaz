-- شغّل هذا الملف في SQL Editor داخل مشروع Supabase.
-- كل صف مرتبط بصاحبه، وسياسات RLS تمنع أي مستخدم من قراءة أو تعديل بيانات غيره.
create extension if not exists pgcrypto;

create table if not exists public.tasks (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  title text not null,
  subject text,
  start_time time,
  end_time time,
  task_date date not null default current_date,
  priority text not null default 'متوسطة',
  completed boolean not null default false,
  notes text,
  created_at timestamptz not null default now()
);

create table if not exists public.personal_records (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  title text not null,
  category text not null,
  content text,
  created_at timestamptz not null default now()
);

alter table public.tasks enable row level security;
alter table public.personal_records enable row level security;

drop policy if exists "Users manage their own tasks" on public.tasks;
create policy "Users manage their own tasks" on public.tasks
for all to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);

drop policy if exists "Users manage their own records" on public.personal_records;
create policy "Users manage their own records" on public.personal_records
for all to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);

create index if not exists tasks_user_date_idx on public.tasks(user_id, task_date);
create index if not exists records_user_created_idx on public.personal_records(user_id, created_at desc);
create table if not exists public.tasks(id uuid primary key default gen_random_uuid(),owner_id uuid not null default auth.uid(),title text not null check(char_length(title) between 1 and 200),status text not null default 'todo' check(status in ('todo','doing','done')),priority int not null default 3 check(priority between 1 and 5),created_at timestamptz not null default now());
create index if not exists tasks_owner_status_idx on public.tasks(owner_id,status,created_at desc);
alter table public.tasks enable row level security;
create policy "own tasks select" on public.tasks for select using(auth.uid()=owner_id);
create policy "own tasks insert" on public.tasks for insert with check(auth.uid()=owner_id);
create policy "own tasks update" on public.tasks for update using(auth.uid()=owner_id) with check(auth.uid()=owner_id);
create policy "own tasks delete" on public.tasks for delete using(auth.uid()=owner_id);

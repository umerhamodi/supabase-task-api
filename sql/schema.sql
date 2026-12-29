create schema if not exists private;
create table organizations(id uuid primary key default gen_random_uuid(),name text);
create table memberships(org_id uuid references organizations, user_id uuid, role text check(role in('admin','member')), primary key(org_id,user_id));
create table invoices(id uuid primary key default gen_random_uuid(),org_id uuid references organizations,amount numeric,created_by uuid);
create table audit_log(id bigint generated always as identity primary key,org_id uuid,actor uuid,action text,at timestamptz default now());
create or replace function private.is_member(_org uuid) returns boolean language sql security definer stable as
$$ select exists(select 1 from memberships where org_id=_org and user_id=auth.uid()) $$;
alter table invoices enable row level security; alter table memberships enable row level security;
create policy invoices_select on invoices for select using(private.is_member(org_id));
create policy invoices_insert on invoices for insert with check(private.is_member(org_id));
create policy invoices_delete on invoices for delete using(exists(select 1 from memberships where org_id=invoices.org_id and user_id=auth.uid() and role='admin'));
create index idx_invoices_org on invoices(org_id);
begin;

-- 0) Helper functions

create or replace function public.is_admin(uid uuid)
    returns boolean
    language sql
    stable
    security definer
    set search_path = public
as $$
select exists (
    select 1
    from public.user_roles
    where "userId" = uid
      and role = 'ADMIN'
);
$$;

create or replace function public.is_admin_or_mod(uid uuid)
    returns boolean
    language sql
    stable
    security definer
    set search_path = public
as $$
select exists (
    select 1
    from public.user_roles
    where "userId" = uid
      and role in ('ADMIN','MODERATOR')
);
$$;

grant execute on function public.is_admin(uuid) to authenticated;
grant execute on function public.is_admin_or_mod(uuid) to authenticated;

-- 1) Grants
grant usage on schema public to anon, authenticated;

grant select, insert, update on public.users to authenticated;
grant select on public.user_roles to authenticated;
grant select on public.subscriptions to authenticated;
grant select on public.donations to authenticated;

-- 2) Enable RLS
alter table public.users enable row level security;
alter table public.user_roles enable row level security;
alter table public.subscriptions enable row level security;
alter table public.donations enable row level security;

-- 3) USERS policies

drop policy if exists users_select on public.users;
create policy users_select
    on public.users
    for select
    to authenticated
    using (
    auth.uid() = id
        or public.is_admin_or_mod(auth.uid())
    );

drop policy if exists users_update on public.users;
create policy users_update
    on public.users
    for update
    to authenticated
    using (auth.uid() = id)
    with check (auth.uid() = id);

drop policy if exists users_insert on public.users;
create policy users_insert
    on public.users
    for insert
    to authenticated
    with check (auth.uid() = id);

-- 4) USER_ROLES policies

drop policy if exists user_roles_select on public.user_roles;
create policy user_roles_select
    on public.user_roles
    for select
    to authenticated
    using (
    auth.uid() = "userId"
        or public.is_admin_or_mod(auth.uid())
    );

-- 🔒 Only ADMIN can change roles (no moderator escalation)

drop policy if exists user_roles_adminmod_manage on public.user_roles;

drop policy if exists user_roles_admin_insert on public.user_roles;
create policy user_roles_admin_insert
    on public.user_roles
    for insert
    to authenticated
    with check (public.is_admin(auth.uid()));

drop policy if exists user_roles_admin_update on public.user_roles;
create policy user_roles_admin_update
    on public.user_roles
    for update
    to authenticated
    using (public.is_admin(auth.uid()))
    with check (public.is_admin(auth.uid()));

drop policy if exists user_roles_admin_delete on public.user_roles;
create policy user_roles_admin_delete
    on public.user_roles
    for delete
    to authenticated
    using (public.is_admin(auth.uid()));

-- 5) SUBSCRIPTIONS policies

drop policy if exists subscriptions_select on public.subscriptions;
create policy subscriptions_select
    on public.subscriptions
    for select
    to authenticated
    using (
    auth.uid() = "userId"
        or public.is_admin_or_mod(auth.uid())
    );

-- 6) DONATIONS policies

drop policy if exists donations_select on public.donations;
create policy donations_select
    on public.donations
    for select
    to authenticated
    using (
    auth.uid() = "userId"
        or public.is_admin_or_mod(auth.uid())
    );

commit;

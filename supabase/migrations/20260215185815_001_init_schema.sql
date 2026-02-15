begin;

create extension if not exists pgcrypto;

-- ENUMS
do $$
    begin
        if not exists (select 1 from pg_type where typname = 'app_role') then
            create type public.app_role as enum ('SUPPORTER', 'MODERATOR', 'ADMIN');
        end if;

        if not exists (select 1 from pg_type where typname = 'supporter_status') then
            create type public.supporter_status as enum ('ACTIVE', 'PAST_DUE', 'CANCELED');
        end if;
    end $$;

-- TABLES

create table if not exists public.users (
                                            id uuid primary key references auth.users(id) on delete cascade,
                                            username text not null unique,
                                            "firstName" text,
                                            "lastName" text,
                                            email text,
                                            phone_number text
);

create index if not exists idx_users_username on public.users (username);

create table if not exists public.user_roles (
                                                 id bigserial primary key,
                                                 "userId" uuid not null references public.users(id) on delete cascade,
                                                 role public.app_role not null,
                                                 unique ("userId", role)
);

create index if not exists idx_user_roles_userid on public.user_roles ("userId");
create index if not exists idx_user_roles_role on public.user_roles (role);

create table if not exists public.subscriptions (
                                                    id uuid primary key default gen_random_uuid(),
                                                    "userId" uuid not null references public.users(id) on delete cascade,
                                                    supporter_status public.supporter_status not null,
                                                    price numeric(10,2) not null check (price >= 0),
                                                    period_start timestamptz,
                                                    period_end timestamptz
);

create index if not exists idx_subscriptions_userid on public.subscriptions ("userId");
create index if not exists idx_subscriptions_status on public.subscriptions (supporter_status);

create table if not exists public.donations (
                                                id uuid primary key default gen_random_uuid(),
                                                "userId" uuid not null references public.users(id) on delete cascade,
                                                amount numeric(10,2) not null check (amount >= 0),
                                                processed_at timestamptz not null default now()
);

create index if not exists idx_donations_userid on public.donations ("userId");

commit;

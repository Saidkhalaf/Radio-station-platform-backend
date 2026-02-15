begin;


-- USERS CONSTRAINTS

alter table public.users
    drop constraint if exists users_username_len_chk,
    add constraint users_username_len_chk
        check (char_length(username) between 3 and 30);

alter table public.users
    drop constraint if exists users_username_format_chk,
    add constraint users_username_format_chk
        check (username ~ '^[a-zA-Z0-9_]+$');

alter table public.users
    drop constraint if exists users_email_format_chk,
    add constraint users_email_format_chk
        check (email is null or email ~* '^[A-Z0-9._%+\-]+@[A-Z0-9.\-]+\.[A-Z]{2,}$');

create unique index if not exists uq_users_email
    on public.users (lower(email))
    where email is not null;

alter table public.users
    drop constraint if exists users_phone_e164_chk,
    add constraint users_phone_e164_chk
        check (phone_number is null or phone_number ~ '^\+[1-9]\d{7,14}$');

create unique index if not exists uq_users_phone
    on public.users (phone_number)
    where phone_number is not null;

alter table public.users
    drop constraint if exists users_firstname_len_chk,
    add constraint users_firstname_len_chk
        check ("firstName" is null or char_length("firstName") <= 100);

alter table public.users
    drop constraint if exists users_lastname_len_chk,
    add constraint users_lastname_len_chk
        check ("lastName" is null or char_length("lastName") <= 100);


-- SUBSCRIPTIONS CONSTRAINTS

alter table public.subscriptions
    drop constraint if exists subscriptions_period_order_chk,
    add constraint subscriptions_period_order_chk
        check (
            period_start is null
                or period_end is null
                or period_start <= period_end
            );


-- DONATIONS CONSTRAINTS

alter table public.donations
    drop constraint if exists donations_processed_at_not_future_chk,
    add constraint donations_processed_at_not_future_chk
        check (processed_at <= now() + interval '5 minutes');

commit;

begin;

alter table if exists public.subscriptions
    add column if not exists stripe_subscription_id text,
    add column if not exists stripe_customer_id text,
    add column if not exists cancel_at_period_end boolean not null default false;

-- Backfill safe defaults (only if you already have rows)
update public.subscriptions
set cancel_at_period_end = false
where cancel_at_period_end is null;

-- Stripe identifiers should be unique / fast to look up
create unique index if not exists subscriptions_stripe_subscription_id_key
    on public.subscriptions (stripe_subscription_id)
    where stripe_subscription_id is not null;

create index if not exists subscriptions_stripe_customer_id_idx
    on public.subscriptions (stripe_customer_id)
    where stripe_customer_id is not null;

commit;

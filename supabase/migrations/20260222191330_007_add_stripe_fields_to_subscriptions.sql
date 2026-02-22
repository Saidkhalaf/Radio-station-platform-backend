begin;

-- 1) Ensure required Stripe columns exist
alter table if exists public.subscriptions
    add column if not exists stripe_subscription_id text,
    add column if not exists stripe_customer_id text,
    add column if not exists cancel_at_period_end boolean;

-- 2) Backfill + enforce NOT NULL default safely
update public.subscriptions
set cancel_at_period_end = false
where cancel_at_period_end is null;

alter table public.subscriptions
    alter column cancel_at_period_end set default false;

alter table public.subscriptions
    alter column cancel_at_period_end set not null;

-- 3) Unique constraint/index required for UPSERT(onConflict: "stripe_subscription_id")
--    NOTE: onConflict requires a UNIQUE constraint or UNIQUE index that matches the column(s).
create unique index if not exists subscriptions_stripe_subscription_id_key
    on public.subscriptions (stripe_subscription_id);

-- 4) Helpful lookup index (optional but good)
create index if not exists subscriptions_stripe_customer_id_idx
    on public.subscriptions (stripe_customer_id);

commit;

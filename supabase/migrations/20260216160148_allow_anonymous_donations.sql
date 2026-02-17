begin;

-- Allow anonymous donations by making userId nullable
alter table public.donations
    alter column "userId" drop not null;

-- Add optional fields for anonymous donor information
alter table public.donations
    add column if not exists donor_email text,
    add column if not exists donor_name text,
    add column if not exists stripe_payment_intent_id text unique;

-- Add index for Stripe payment intent lookups
create index if not exists idx_donations_stripe_payment_intent 
    on public.donations (stripe_payment_intent_id);

-- Add email format validation for anonymous donors
alter table public.donations
    drop constraint if exists donations_donor_email_format_chk,
    add constraint donations_donor_email_format_chk
        check (donor_email is null or donor_email ~* '^[A-Z0-9._%+\-]+@[A-Z0-9.\-]+\.[A-Z]{2,}$');

commit;

begin;

-- ==========================================
-- 1) Create AUTH users (required first)
-- ==========================================
-- minimal fields are enough for local dev

insert into auth.users (id, email)
values
    ('11111111-1111-1111-1111-111111111111', 'visitor@test.com'),
    ('22222222-2222-2222-2222-222222222222', 'supporter@test.com'),
    ('33333333-3333-3333-3333-333333333333', 'moderator@test.com'),
    ('44444444-4444-4444-4444-444444444444', 'admin@test.com')
on conflict (id) do nothing;

-- ==========================================
-- 2) Insert public profiles (tests constraints)
-- ==========================================

insert into public.users (id, username, "firstName", "lastName", email, phone_number)
values
    ('11111111-1111-1111-1111-111111111111','visitor_user','Vince','Visitor','visitor@test.com','+32470000001'),
    ('22222222-2222-2222-2222-222222222222','supporter_user','Sara','Supporter','supporter@test.com','+32470000002'),
    ('33333333-3333-3333-3333-333333333333','moderator_user','Mike','Moderator','moderator@test.com','+32470000003'),
    ('44444444-4444-4444-4444-444444444444','admin_user','Alice','Admin','admin@test.com','+32470000004')
on conflict (id) do nothing;

-- ==========================================
-- 3) Assign roles
-- ==========================================

insert into public.user_roles ("userId", role) values
                                                   ('22222222-2222-2222-2222-222222222222','SUPPORTER'),
                                                   ('33333333-3333-3333-3333-333333333333','MODERATOR'),
                                                   ('44444444-4444-4444-4444-444444444444','ADMIN')
on conflict ("userId", role) do nothing;

-- ==========================================
-- 4) Create subscription (supporter test)
-- ==========================================

insert into public.subscriptions
("userId", supporter_status, price, period_start, period_end)
values
    ('22222222-2222-2222-2222-222222222222','ACTIVE',9.99, now(), now() + interval '30 days');

-- ==========================================
-- 5) Add donation
-- ==========================================

insert into public.donations ("userId", amount)
values ('22222222-2222-2222-2222-222222222222', 5.00);

commit;

select u.username, r.role, s.supporter_status
from public.users u
left join public.user_roles r on r."userId" = u.id
left join public.subscriptions s on s."userId" = u.id
order by username;

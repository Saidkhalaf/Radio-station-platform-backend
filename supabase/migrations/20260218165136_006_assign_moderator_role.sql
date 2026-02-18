begin;

-- RPC: Admin assigns MODERATOR role to an existing user
create or replace function public.assign_moderator(target_user_id uuid)
    returns void
    language plpgsql
    security definer
    set search_path = public
as $$
begin
    -- only ADMIN can assign roles
    if not public.is_admin(auth.uid()) then
        raise exception 'forbidden' using errcode = '42501';
    end if;

    -- user must exist (profile exists)
    if not exists (select 1 from public.users u where u.id = target_user_id) then
        raise exception 'not found' using errcode = 'P0002';
    end if;

    -- idempotent insert
    insert into public.user_roles ("userId", role)
    values (target_user_id, 'MODERATOR')
    on conflict ("userId", role) do nothing;
end;
$$;

grant execute on function public.assign_moderator(uuid) to authenticated;

commit;

-- Edição restrita (issue #9): só quem está na lista "editores" pode alterar o planejamento.
-- Todos com e-mail @detran.sp.gov.br e usuário criado continuam podendo consultar.
-- Rode uma vez no SQL Editor do Supabase, DEPOIS do schema.sql.
--
-- Editor: andre.igarashi@detran.sp.gov.br. Leitores: os demais usuários cadastrados.
do $$
declare
  v text := lower('andre.igarashi@detran.sp.gov.br');
begin
  if v like 'coloque_aqui%' then
    raise exception 'Troque o e-mail do André na linha marcada antes de rodar.';
  end if;
  create table if not exists public.editores (
    email text primary key check (email = lower(email))
  );
  insert into public.editores (email) values (v) on conflict do nothing;
end $$;

alter table public.editores enable row level security;
revoke all on table public.editores from anon;
grant select on table public.editores to authenticated;

drop policy if exists "equipe ve editores" on public.editores;
create policy "equipe ve editores" on public.editores
  for select to authenticated using (public.is_equipe());

create or replace function public.is_editor()
returns boolean
language sql
stable
security definer
set search_path = public
as $$
  select exists (
    select 1 from public.editores e
    where e.email = lower(auth.jwt() ->> 'email')
  )
$$;

-- Troca as regras de escrita: antes qualquer pessoa da equipe; agora só editores.
drop policy if exists "equipe cria" on public.docs;
drop policy if exists "equipe altera" on public.docs;
drop policy if exists "equipe exclui" on public.docs;
drop policy if exists "editor cria" on public.docs;
drop policy if exists "editor altera" on public.docs;
drop policy if exists "editor exclui" on public.docs;

create policy "editor cria" on public.docs
  for insert to authenticated with check (public.is_editor());
create policy "editor altera" on public.docs
  for update to authenticated using (public.is_editor()) with check (public.is_editor());
create policy "editor exclui" on public.docs
  for delete to authenticated using (public.is_editor());

-- Para dar edição a mais alguém no futuro:
--   insert into public.editores (email) values ('nome.sobrenome@detran.sp.gov.br');
-- Para tirar:
--   delete from public.editores where email = 'nome.sobrenome@detran.sp.gov.br';

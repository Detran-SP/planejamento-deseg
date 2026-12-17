-- Estrutura do banco do Gantt da Divisão de Estudos para Segurança no Trânsito.
-- Rode uma vez no SQL Editor do Supabase.
-- Só quem entra com e-mail @detran.sp.gov.br consegue ler ou editar os dados.

create table if not exists public.docs (
  path        text primary key
              check (path ~ '^(projects|acts|dels|config)/[A-Za-z0-9_.:@+~-]+$'),
  data        jsonb not null,
  updated_at  timestamptz not null default now(),
  updated_by  text
);

-- Domínio autorizado. Para liberar outro domínio, altere esta função.
create or replace function public.is_equipe()
returns boolean
language sql
stable
as $$
  select coalesce(lower(auth.jwt() ->> 'email') like '%@detran.sp.gov.br', false)
$$;

-- Registra quem e quando alterou cada item.
create or replace function public.docs_stamp()
returns trigger
language plpgsql
as $$
begin
  new.updated_at := now();
  new.updated_by := coalesce(auth.jwt() ->> 'email', new.updated_by);
  return new;
end;
$$;

drop trigger if exists docs_stamp on public.docs;
create trigger docs_stamp before insert or update on public.docs
for each row execute function public.docs_stamp();

-- Permissão de acesso pela API (só para quem fez login; as regras abaixo filtram o domínio).
revoke all on table public.docs from anon;
grant select, insert, update, delete on table public.docs to authenticated;

alter table public.docs enable row level security;

drop policy if exists "equipe le" on public.docs;
drop policy if exists "equipe cria" on public.docs;
drop policy if exists "equipe altera" on public.docs;
drop policy if exists "equipe exclui" on public.docs;

create policy "equipe le" on public.docs
  for select to authenticated using (public.is_equipe());
create policy "equipe cria" on public.docs
  for insert to authenticated with check (public.is_equipe());
create policy "equipe altera" on public.docs
  for update to authenticated using (public.is_equipe()) with check (public.is_equipe());
create policy "equipe exclui" on public.docs
  for delete to authenticated using (public.is_equipe());

-- Atualização em tempo real entre as pessoas que estão com a página aberta.
alter table public.docs replica identity full;
do $$
begin
  if not exists (
    select 1 from pg_publication_tables
    where pubname = 'supabase_realtime' and schemaname = 'public' and tablename = 'docs'
  ) then
    alter publication supabase_realtime add table public.docs;
  end if;
end $$;

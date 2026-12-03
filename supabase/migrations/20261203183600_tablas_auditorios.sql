-- Auditorios 2027 · tablas (aplicada en el proyecto Supabase "Auditorios 2027", ref wcvrfekjnnuczyirmill)
create table if not exists public.eventos (
  id text primary key,
  data jsonb not null,
  updated_at timestamptz not null default now()
);
create table if not exists public.seguimiento (
  id text primary key,
  data jsonb not null,
  updated_at timestamptz not null default now()
);
alter table public.eventos enable row level security;
alter table public.seguimiento enable row level security;
-- Acceso con la clave pública: quien tenga el enlace puede ver y editar.
create policy "eventos_leer" on public.eventos for select to anon, authenticated using (true);
create policy "eventos_crear" on public.eventos for insert to anon, authenticated with check (true);
create policy "eventos_editar" on public.eventos for update to anon, authenticated using (true) with check (true);
create policy "eventos_borrar" on public.eventos for delete to anon, authenticated using (true);
create policy "seguimiento_leer" on public.seguimiento for select to anon, authenticated using (true);
create policy "seguimiento_crear" on public.seguimiento for insert to anon, authenticated with check (true);
create policy "seguimiento_editar" on public.seguimiento for update to anon, authenticated using (true) with check (true);
create policy "seguimiento_borrar" on public.seguimiento for delete to anon, authenticated using (true);
-- Actualización en vivo
alter table public.eventos replica identity full;
alter table public.seguimiento replica identity full;
alter publication supabase_realtime add table public.eventos;
alter publication supabase_realtime add table public.seguimiento;

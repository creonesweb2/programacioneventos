-- Control de edición simultánea: cada guardado sube la versión; si otra persona guardó antes, la página avisa.
alter table public.eventos add column if not exists version integer not null default 1, add column if not exists editor text;
alter table public.seguimiento add column if not exists version integer not null default 1, add column if not exists editor text;

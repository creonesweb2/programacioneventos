# Auditorios 2027 — instrucciones para Claude

Sistema de reservas de auditorios 2027 (sistema SALA) de la Línea de Eventos y Congresos, Universidad El Bosque.
Lo usan **varias personas al mismo tiempo**. Dueña: Leidy Mendoza. Responder siempre en español.

## Dónde vive
- **Página:** `index.html` (un solo archivo: HTML + CSS + JS). Publicada con GitHub Pages en
  https://creonesweb2.github.io/programacioneventos/ (rama `main`, carpeta raíz).
- **Base de datos:** Supabase, proyecto **"Auditorios 2027"**, ref `wcvrfekjnnuczyirmill`,
  URL `https://wcvrfekjnnuczyirmill.supabase.co`. La clave pública (`sb_publishable_…`) está en `index.html`
  (constantes `SUPABASE_URL` y `SUPABASE_KEY`). Nunca poner la clave `service_role` en la página.

## Datos
- `eventos` (id text, data jsonb, version int, editor text, updated_at): eventos de la Línea y programación de Aulas
  (`data.tipo = "aulas"`). Cada evento tiene `data.espacios[]` = {id, espacio, salon, uso, dias:"todos"|[n], hi, hf, montaje}.
- `seguimiento` (misma forma): estado, ID SALA, fecha de solicitud y observaciones de cada reserva.
  Id = `${eventoId}__${espacioId}__${día}` (día 0 = montaje del día anterior).
- Las reservas no se guardan: la página las calcula a partir de los eventos.

## Edición simultánea (no romper)
- Cada guardado hace `update … where id = X and version = V` y sube `version`. Si no actualiza filas, otra persona
  guardó antes: los cambios de un campo se fusionan y se reintentan; los del formulario muestran el aviso «Otra persona cambió este evento».
- Realtime (`postgres_changes`) + presence (quién está en línea). No redibujar tablas mientras alguien escribe (`busy()` / `liveRender()`).

## Flujo de trabajo (rápido)
1. Cambios de base de datos: `apply_migration` con el conector de Supabase y guardar el mismo SQL en `supabase/migrations/`.
   Cambios de datos puntuales: `execute_sql`.
2. Cambios de página: editar `index.html`, `node --check` del script y probar con Playwright (cliente Supabase simulado).
3. `git commit` en `main` y `git push`; GitHub Pages publica en 1–2 minutos. Comprobar en el link.

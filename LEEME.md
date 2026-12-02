# Seguimiento de Proyectos (Render + Supabase)

Sitio para el control y seguimiento de los proyectos del equipo de Proyectos. Mismo esquema que Logtrack:
login, cambios en tiempo real, roles, usuarios creados desde el sitio y auditoría.

## Archivos
- `index.html`  el sitio completo
- `config.js`   URL y clave anon de Supabase (lo único que debes editar)
- `supabase_schema.sql`  tablas, seguridad, auditoría, usuarios y tiempo real
- `supabase_datos.sql`   carga inicial desde Seguimientos_Desarrollo.xlsx (93 requerimientos, 4 proyectos, 4 indicadores)
- `render.yaml`  opcional

## Pasos (unos 15 minutos)
1. Supabase: crea un proyecto NUEVO (recomendado, para no mezclar usuarios con Logtrack).
2. SQL Editor: pega y ejecuta `supabase_schema.sql`; después `supabase_datos.sql`.
3. Authentication > Sign In / Providers: desactiva el registro libre ("Allow new users to sign up").
4. Authentication > Users > Add user (Auto Confirm User): crea TU usuario. El primero que se crea queda como **administrador**.
5. Project Settings > API: copia "Project URL" y la clave `anon public` en `config.js`.
6. Sube los archivos a un repositorio de GitHub nuevo (por ejemplo SeguimientoProyectos).
7. Render: New > Static Site, conecta el repositorio, Build Command vacío, Publish Directory `.`.
8. Entra al sitio, ve a **Usuarios y roles** y crea al resto del equipo desde allí (no hace falta volver a Supabase).

## Roles
- **administrador**: crea y edita proyectos, requerimientos e indicadores; administra usuarios; ve la auditoría.
- **consultor**: ve todo, exporta a Excel y agrega notas de seguimiento. No edita.

## Qué trae
- Panel: cumplimiento, abiertos, vencidos, avance por proyecto, carga por responsable, próximos 14 días.
- Proyectos, Requerimientos (filtros, orden, cambio rápido de estado, notas por requerimiento, exportar a Excel).
- Indicadores con pesos; "Gestión de requerimientos" se calcula solo (hechos / viables).
- Auditoría: quién, fecha y hora, y qué cambió (antes → después). Exportable.
- Menú ocultable; en celular es un panel que se cierra al tocar fuera.

## Notas
- "Vencido" = fecha de compromiso pasada y estado distinto de HECHO / NO VIABLE.
- Las hojas "Hoja 4" y "Hoja 5" del Excel no se cargaron (son notas sueltas, no seguimiento).
- Se corrigió "Requerimentos" a "Requerimientos" y se limpiaron espacios sobrantes al cargar.
- La clave anon es pública por diseño; los datos los protege el login y las políticas RLS del SQL. Nunca pegues la clave service_role.
- Supabase gratis pausa el proyecto tras una semana sin uso; se reactiva desde el panel sin perder datos.

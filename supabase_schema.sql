-- =====================================================================
-- Seguimiento de Proyectos - esquema para Supabase
-- Pégalo completo en Supabase > SQL Editor y ejecútalo UNA sola vez.
-- Después ejecuta supabase_datos.sql para cargar lo que venía en el Excel.
-- =====================================================================

create extension if not exists pgcrypto with schema extensions;

-- ---------- Tablas ----------
create table if not exists public.perfiles (
  id uuid primary key references auth.users(id) on delete cascade,
  email text,
  nombre text,
  rol text not null default 'consultor' check (rol in ('administrador','consultor')),
  activo boolean not null default true,
  creado timestamptz not null default now()
);

create table if not exists public.proyectos (
  id uuid primary key default gen_random_uuid(),
  nombre text not null unique,
  descripcion text,
  lider text,
  estado text not null default 'Activo' check (estado in ('Activo','En pausa','Cerrado')),
  fecha_inicio date,
  fecha_fin date,
  creado timestamptz not null default now(),
  actualizado timestamptz not null default now()
);

create table if not exists public.requerimientos (
  id uuid primary key default gen_random_uuid(),
  proyecto_id uuid not null references public.proyectos(id) on delete cascade,
  proceso text,
  descripcion text not null,
  indicador text,
  detalle text,
  estado text not null default 'PENDIENTE'
    check (estado in ('PENDIENTE','EXPLICACIÓN','DESARROLLADO','PEND. VALIDACIÓN USUARIO','HECHO','NO VIABLE')),
  responsable text,
  co_responsable text,
  fecha_revision date,
  fecha_compromiso date,
  fecha_entrega date,
  tareas text,
  creado timestamptz not null default now(),
  actualizado timestamptz not null default now()
);
create index if not exists requerimientos_proyecto_idx on public.requerimientos(proyecto_id);
create index if not exists requerimientos_estado_idx on public.requerimientos(estado);

create table if not exists public.seguimientos (
  id uuid primary key default gen_random_uuid(),
  requerimiento_id uuid not null references public.requerimientos(id) on delete cascade,
  texto text not null,
  autor_id uuid default auth.uid(),
  autor text,
  creado timestamptz not null default now()
);
create index if not exists seguimientos_req_idx on public.seguimientos(requerimiento_id);

create table if not exists public.indicadores (
  id uuid primary key default gen_random_uuid(),
  orden int not null default 0,
  objetivo text not null,
  formula text,
  peso numeric,
  cumplimiento numeric,
  automatico boolean not null default false,
  actualizado timestamptz not null default now()
);

create table if not exists public.auditoria (
  id bigint generated always as identity primary key,
  fecha timestamptz not null default now(),
  usuario_id uuid,
  usuario text,
  tabla text,
  accion text,
  registro_id text,
  antes jsonb,
  despues jsonb
);
create index if not exists auditoria_fecha_idx on public.auditoria(fecha desc);

-- ---------- Funciones de apoyo ----------
create or replace function public.es_miembro() returns boolean
language sql stable security definer set search_path = public as $$
  select exists (select 1 from public.perfiles where id = auth.uid() and activo);
$$;

create or replace function public.es_admin() returns boolean
language sql stable security definer set search_path = public as $$
  select exists (select 1 from public.perfiles where id = auth.uid() and activo and rol = 'administrador');
$$;

create or replace function public.tocar_actualizado() returns trigger
language plpgsql as $$
begin
  new.actualizado := now();
  return new;
end $$;

drop trigger if exists t_tocar_proyectos on public.proyectos;
create trigger t_tocar_proyectos before update on public.proyectos
  for each row execute function public.tocar_actualizado();
drop trigger if exists t_tocar_requerimientos on public.requerimientos;
create trigger t_tocar_requerimientos before update on public.requerimientos
  for each row execute function public.tocar_actualizado();
drop trigger if exists t_tocar_indicadores on public.indicadores;
create trigger t_tocar_indicadores before update on public.indicadores
  for each row execute function public.tocar_actualizado();

-- El primer usuario que se crea queda como administrador; los demás como consultor.
create or replace function public.nuevo_usuario() returns trigger
language plpgsql security definer set search_path = public as $$
begin
  insert into public.perfiles (id, email, nombre, rol)
  values (
    new.id, new.email,
    coalesce(nullif(new.raw_user_meta_data->>'nombre',''), split_part(new.email,'@',1)),
    case when exists (select 1 from public.perfiles) then 'consultor' else 'administrador' end
  )
  on conflict (id) do nothing;
  return new;
end $$;

drop trigger if exists t_nuevo_usuario on auth.users;
create trigger t_nuevo_usuario after insert on auth.users
  for each row execute function public.nuevo_usuario();

-- Nunca dejar el sitio sin un administrador activo.
create or replace function public.proteger_ultimo_admin() returns trigger
language plpgsql security definer set search_path = public as $$
begin
  if old.rol = 'administrador' and old.activo
     and (tg_op = 'DELETE' or new.rol <> 'administrador' or not new.activo)
     and not exists (select 1 from public.perfiles where id <> old.id and rol = 'administrador' and activo) then
    raise exception 'Debe quedar al menos un administrador activo';
  end if;
  return case when tg_op = 'DELETE' then old else new end;
end $$;

drop trigger if exists t_proteger_admin on public.perfiles;
create trigger t_proteger_admin before update or delete on public.perfiles
  for each row execute function public.proteger_ultimo_admin();

-- ---------- Auditoría de cambios ----------
create or replace function public.auditar() returns trigger
language plpgsql security definer set search_path = public as $$
declare uid uuid := auth.uid(); nom text; rid text;
begin
  if uid is null then                      -- cargas desde el SQL Editor no se auditan
    return case when tg_op = 'DELETE' then old else new end;
  end if;
  select coalesce(nombre, email) into nom from public.perfiles where id = uid;
  if tg_op = 'INSERT' then
    insert into public.auditoria(usuario_id, usuario, tabla, accion, registro_id, despues)
    values (uid, nom, tg_table_name, 'CREAR', to_jsonb(new)->>'id', to_jsonb(new));
    return new;
  elsif tg_op = 'UPDATE' then
    if to_jsonb(new) - 'actualizado' = to_jsonb(old) - 'actualizado' then return new; end if;
    insert into public.auditoria(usuario_id, usuario, tabla, accion, registro_id, antes, despues)
    values (uid, nom, tg_table_name, 'MODIFICAR', to_jsonb(new)->>'id', to_jsonb(old), to_jsonb(new));
    return new;
  else
    insert into public.auditoria(usuario_id, usuario, tabla, accion, registro_id, antes)
    values (uid, nom, tg_table_name, 'ELIMINAR', to_jsonb(old)->>'id', to_jsonb(old));
    return old;
  end if;
end $$;

do $$
declare t text;
begin
  foreach t in array array['proyectos','requerimientos','seguimientos','indicadores','perfiles'] loop
    execute format('drop trigger if exists t_auditar on public.%I', t);
    execute format('create trigger t_auditar after insert or update or delete on public.%I
                    for each row execute function public.auditar()', t);
  end loop;
end $$;

-- ---------- Seguridad (RLS) ----------
alter table public.perfiles       enable row level security;
alter table public.proyectos      enable row level security;
alter table public.requerimientos enable row level security;
alter table public.seguimientos   enable row level security;
alter table public.indicadores    enable row level security;
alter table public.auditoria      enable row level security;

-- perfiles
drop policy if exists p_perfiles_sel on public.perfiles;
create policy p_perfiles_sel on public.perfiles for select to authenticated
  using (id = auth.uid() or public.es_miembro());
drop policy if exists p_perfiles_upd on public.perfiles;
create policy p_perfiles_upd on public.perfiles for update to authenticated
  using (public.es_admin()) with check (public.es_admin());

-- proyectos, requerimientos, indicadores: todos ven, solo el administrador edita
do $$
declare t text;
begin
  foreach t in array array['proyectos','requerimientos','indicadores'] loop
    execute format('drop policy if exists p_%1$s_sel on public.%1$s', t);
    execute format('create policy p_%1$s_sel on public.%1$s for select to authenticated using (public.es_miembro())', t);
    execute format('drop policy if exists p_%1$s_ins on public.%1$s', t);
    execute format('create policy p_%1$s_ins on public.%1$s for insert to authenticated with check (public.es_admin())', t);
    execute format('drop policy if exists p_%1$s_upd on public.%1$s', t);
    execute format('create policy p_%1$s_upd on public.%1$s for update to authenticated using (public.es_admin()) with check (public.es_admin())', t);
    execute format('drop policy if exists p_%1$s_del on public.%1$s', t);
    execute format('create policy p_%1$s_del on public.%1$s for delete to authenticated using (public.es_admin())', t);
  end loop;
end $$;

-- seguimientos (notas): todos ven y agregan; borra el administrador o quien la escribió
drop policy if exists p_seg_sel on public.seguimientos;
create policy p_seg_sel on public.seguimientos for select to authenticated using (public.es_miembro());
drop policy if exists p_seg_ins on public.seguimientos;
create policy p_seg_ins on public.seguimientos for insert to authenticated
  with check (public.es_miembro() and autor_id = auth.uid());
drop policy if exists p_seg_upd on public.seguimientos;
create policy p_seg_upd on public.seguimientos for update to authenticated
  using (public.es_admin() or autor_id = auth.uid()) with check (public.es_admin() or autor_id = auth.uid());
drop policy if exists p_seg_del on public.seguimientos;
create policy p_seg_del on public.seguimientos for delete to authenticated
  using (public.es_admin() or autor_id = auth.uid());

-- auditoría: solo la lee el administrador (la escribe el trigger)
drop policy if exists p_aud_sel on public.auditoria;
create policy p_aud_sel on public.auditoria for select to authenticated using (public.es_admin());

-- ---------- Gestión de usuarios desde el sitio (solo administrador) ----------
create or replace function public.admin_crear_usuario(p_email text, p_password text, p_nombre text, p_rol text)
returns uuid language plpgsql security definer set search_path = public, auth, extensions as $$
declare uid uuid := gen_random_uuid(); mail text := lower(trim(p_email));
begin
  if not public.es_admin() then raise exception 'Solo el administrador puede crear usuarios'; end if;
  if p_rol not in ('administrador','consultor') then raise exception 'Rol no válido'; end if;
  if mail is null or mail = '' then raise exception 'Falta el correo'; end if;
  if length(coalesce(p_password,'')) < 8 then raise exception 'La contraseña debe tener al menos 8 caracteres'; end if;
  if exists (select 1 from auth.users where lower(email) = mail) then raise exception 'Ese correo ya existe'; end if;

  insert into auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at,
                          raw_app_meta_data, raw_user_meta_data, created_at, updated_at,
                          confirmation_token, email_change, email_change_token_new, recovery_token)
  values ('00000000-0000-0000-0000-000000000000', uid, 'authenticated', 'authenticated', mail,
          extensions.crypt(p_password, extensions.gen_salt('bf')), now(),
          '{"provider":"email","providers":["email"]}'::jsonb,
          jsonb_build_object('nombre', p_nombre), now(), now(), '', '', '', '');

  insert into auth.identities (id, user_id, identity_data, provider, provider_id, last_sign_in_at, created_at, updated_at)
  values (gen_random_uuid(), uid, jsonb_build_object('sub', uid::text, 'email', mail, 'email_verified', true),
          'email', uid::text, now(), now(), now());

  update public.perfiles set nombre = coalesce(nullif(trim(p_nombre),''), nombre), rol = p_rol where id = uid;
  return uid;
end $$;

create or replace function public.admin_cambiar_clave(p_user uuid, p_password text)
returns void language plpgsql security definer set search_path = public, auth, extensions as $$
begin
  if not public.es_admin() then raise exception 'Solo el administrador puede cambiar contraseñas'; end if;
  if length(coalesce(p_password,'')) < 8 then raise exception 'La contraseña debe tener al menos 8 caracteres'; end if;
  update auth.users set encrypted_password = extensions.crypt(p_password, extensions.gen_salt('bf')), updated_at = now()
   where id = p_user;
end $$;

create or replace function public.admin_eliminar_usuario(p_user uuid)
returns void language plpgsql security definer set search_path = public, auth as $$
begin
  if not public.es_admin() then raise exception 'Solo el administrador puede eliminar usuarios'; end if;
  if p_user = auth.uid() then raise exception 'No puedes eliminar tu propio usuario'; end if;
  delete from auth.users where id = p_user;
end $$;

revoke all on function public.admin_crear_usuario(text,text,text,text) from public, anon;
revoke all on function public.admin_cambiar_clave(uuid,text) from public, anon;
revoke all on function public.admin_eliminar_usuario(uuid) from public, anon;
grant execute on function public.admin_crear_usuario(text,text,text,text) to authenticated;
grant execute on function public.admin_cambiar_clave(uuid,text) to authenticated;
grant execute on function public.admin_eliminar_usuario(uuid) to authenticated;
grant execute on function public.es_miembro() to authenticated;
grant execute on function public.es_admin() to authenticated;

-- ---------- Tiempo real ----------
do $$
declare t text;
begin
  foreach t in array array['proyectos','requerimientos','seguimientos','indicadores','perfiles'] loop
    begin
      execute format('alter publication supabase_realtime add table public.%I', t);
    exception when duplicate_object then null;
    end;
  end loop;
end $$;

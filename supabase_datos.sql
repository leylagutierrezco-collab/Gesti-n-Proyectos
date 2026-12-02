-- Datos iniciales tomados de Seguimientos_Desarrollo.xlsx (hoja Proyectos Requerimientos)
-- Ejecutar DESPUÉS de supabase_schema.sql

insert into public.proyectos (nombre, descripcion) values
  ('WCF2', 'Warehouse Control Flow: flujo de producción a operaciones, almacenamiento, despacho y CEDI, integrado con SIESA'),
  ('TAC Legal', null),
  ('TAC Laboral', null),
  ('PTA', null)
on conflict (nombre) do nothing;

insert into public.requerimientos (proyecto_id, proceso, descripcion, indicador, detalle, estado, responsable, co_responsable, fecha_revision, fecha_compromiso, fecha_entrega, tareas) values
  ((select id from public.proyectos where nombre='WCF2'), null, 'Otros despachos en cedis diferentes a TAT', null, null, 'HECHO', 'Francisco Martinez', null, null, '2026-07-27', '2026-07-31', null),
  ((select id from public.proyectos where nombre='WCF2'), null, 'Otros despachos en planta difentes a moderno, econored y transferencias
agregar B2B ( tener presente que traiga solo lo correspondiente del centro operativo)', null, null, 'HECHO', 'Francisco Martinez', null, null, '2026-07-27', '2026-07-31', null),
  ((select id from public.proyectos where nombre='WCF2'), null, 'Mercaderias', 'Objetivo Variable Septiembre', 'Octubre', 'HECHO', 'Francisco Martinez', 'Santiago Torres y Rosa Ruiz', '2026-09-04', '2026-07-27', null, 'revisar caso en pruebas Francisco'),
  ((select id from public.proyectos where nombre='WCF2'), null, 'Maquila', 'Objetivo Variable Septiembre', 'Octubre', 'PENDIENTE', 'Francisco Martinez', 'planeación, operaciones, almacen de insumos y producción', '2026-09-10', '2026-07-28', null, 'soliciar flujo Sandra Vanaegas'),
  ((select id from public.proyectos where nombre='WCF2'), null, 'Devoluciones de canal moderno y econored (Planta Funza)', null, null, 'PENDIENTE', 'Francisco Martinez', 'Alix Ramos', null, '2026-07-28', null, null),
  ((select id from public.proyectos where nombre='WCF2'), null, 'Prepicking digital ( pdf)', 'Objetivo Variable Septiembre', 'Prioridad semana del 19 al 23', 'HECHO', 'Francisco Martinez', 'JohnGuzman', '2026-09-11', '2026-07-29', null, null),
  ((select id from public.proyectos where nombre='TAC Legal'), 'Legal', 'Entrega de los desarrollos realizados en agosto carga de otros documentos y carga masiva de contratos', 'Objetivo Variable Septiembre', 'Octubre', 'HECHO', 'Francisco Martinez', 'Mayra', null, '2026-09-30', null, null),
  ((select id from public.proyectos where nombre='TAC Legal'), 'Legal', 'Documentos de contratación, paquete de ingreso, otrosí, cartas y cualquier comunicación que requiera la debida firma del empleado y empleador.', 'Requerimientos', null, 'HECHO', 'Francisco Martinez', 'Mayra', null, '2026-09-30', null, 'validar nueva reunión
consultar donde encontrar las tablas de nomina/ Sandra V'),
  ((select id from public.proyectos where nombre='TAC Laboral'), null, 'Entrega de modulo de contratos laborales', 'Objetivo Variable Septiembre', 'Prioridad semana del 19 al 23', 'HECHO', 'Francisco Martinez', 'Erika Organista', null, '2026-09-30', '2026-10-31', null),
  ((select id from public.proyectos where nombre='TAC Laboral'), null, 'Creación de encuenta actualización de datos', 'Requerimientos', null, 'HECHO', 'Francisco Martinez', 'Paula Garcia', null, '2026-08-13', '2026-08-13', null),
  ((select id from public.proyectos where nombre='PTA'), 'Oracle', 'Proyecto ORACLE', 'Objetivo Variable Noviembre', null, 'PENDIENTE', 'Francisco Martinez', 'Natalia Castillo', '2026-09-15', null, null, null),
  ((select id from public.proyectos where nombre='TAC Legal'), 'Legal', 'Mejora de la edición de la plantilla', 'Requerimientos', null, 'HECHO', 'Francisco Martinez', 'Mayra', null, null, null, null),
  ((select id from public.proyectos where nombre='TAC Legal'), 'Legal', 'Indicadores Dashboard', 'Requerimientos', null, 'HECHO', 'Francisco Martinez', 'Mayra', null, '2026-08-13', '2026-08-13', null),
  ((select id from public.proyectos where nombre='TAC Legal'), 'Legal', 'Datos adicionales conductores', 'Requerimientos', null, 'HECHO', 'Francisco Martinez', 'Mayra', null, '2026-08-13', '2026-08-13', null),
  ((select id from public.proyectos where nombre='WCF2'), null, 'Despacho con divisón de folios', 'Requerimientos', 'explicación próxima semana 7 al 13', 'DESARROLLADO', 'Francisco Martinez', 'JohnGuzman', null, '2026-08-11', null, 'hacer el proceso con la planta funza'),
  ((select id from public.proyectos where nombre='WCF2'), 'CALIDAD', 'Calidad flujo de las bodegas del 01 al 89 y 89 al 01', 'Objetivo Variable Septiembre', 'Prioridad semana del 19 al 23', 'HECHO', 'Francisco Martinez', 'Marcela Mendoza', '2026-09-08', '2026-09-30', '2026-10-31', 'soliciar flujo Sandra Vanaegas'),
  ((select id from public.proyectos where nombre='WCF2'), 'MANUFACTURA', 'Conciliación de PT', null, 'El ingreso al 01 y luego salida del 01 y posterior entrega al 02', 'HECHO', 'Francisco Martinez', null, null, '2026-08-31', null, null),
  ((select id from public.proyectos where nombre='TAC Legal'), 'Legal', 'Automatización de envíos', 'Requerimientos', 'Desarrollar la funcionalidad para que el sistema envíe automáticamente el contrato firmado a todas las partes intervinientes', 'HECHO', 'Francisco Martinez', 'Mayra', null, null, null, null),
  ((select id from public.proyectos where nombre='TAC Legal'), 'Legal', 'Capacidad de crear autorizadores de contratos a partir de la herramienta', 'Requerimientos', null, 'HECHO', 'Francisco Martinez', 'Mayra', null, null, null, null),
  ((select id from public.proyectos where nombre='TAC Legal'), 'Legal', 'Generación de reportes:', 'Requerimientos', 'Habilitar herramientas de reportería para el control administrativo de los documentos', 'HECHO', 'Francisco Martinez', 'Mayra', null, null, null, null),
  ((select id from public.proyectos where nombre='TAC Laboral'), null, 'Paz y salvo, documento que vimos ayer y el envío del paquete de retiro.', 'Requerimientos', null, 'PENDIENTE', 'Francisco Martinez', 'Rosalia Triana', null, '2026-10-30', null, null),
  ((select id from public.proyectos where nombre='TAC Laboral'), null, 'Liquidación para firma del empleado.', 'Requerimientos', null, 'PENDIENTE', 'Francisco Martinez', 'Rosalia Triana', null, '2026-10-30', null, null),
  ((select id from public.proyectos where nombre='WCF2'), null, 'lote y ubicación( revisar permiso montacarguista) planta malambo', null, null, 'HECHO', 'Francisco Martinez', 'Ketty Padilla', null, null, null, null),
  ((select id from public.proyectos where nombre='WCF2'), null, 'Usuario de Jorge Serna no funciona para cargar devoluciones', null, null, 'HECHO', 'Francisco Martinez', 'Jorge Serna', null, null, null, null),
  ((select id from public.proyectos where nombre='WCF2'), null, 'restricción para ajustar el inventario por producto, deberia siempre tener un paquete asociado', null, null, 'HECHO', 'Francisco Martinez', null, null, '2026-08-31', null, null),
  ((select id from public.proyectos where nombre='WCF2'), null, 'Despacho con conector', 'Objetivo Variable Septiembre', 'Octubre', 'PENDIENTE', 'Francisco Martinez', null, null, '2026-09-30', null, null),
  ((select id from public.proyectos where nombre='WCF2'), null, 'Recepción con conector Bodega 02 , y posterior se envia a la 99 y 16 y otras', null, null, 'PENDIENTE', 'Francisco Martinez', null, null, '2026-09-30', null, null),
  ((select id from public.proyectos where nombre='WCF2'), null, 'consulta del Inventario de siesa vs wcf2 ( mesa de control)', 'Objetivo Variable Septiembre', 'Octubre', 'HECHO', 'Francisco Martinez', null, null, '2026-09-30', null, null),
  ((select id from public.proyectos where nombre='WCF2'), null, 'Limpieza de pedidos que no se logro cerrar porque ya habian cambiado de estado', null, null, 'PENDIENTE', 'Francisco Martinez', null, null, null, null, null),
  ((select id from public.proyectos where nombre='WCF2'), null, 'Alartas de vencimiento', null, null, 'HECHO', 'Francisco Martinez', null, null, '2026-09-30', null, null),
  ((select id from public.proyectos where nombre='WCF2'), null, 'Fechas de vencimientos por canal o cliente', null, null, 'PENDIENTE', 'Francisco Martinez', null, null, null, null, null),
  ((select id from public.proyectos where nombre='WCF2'), null, 'Devoluciones en cedis por escaner', null, null, 'PENDIENTE', 'Francisco Martinez', null, null, null, null, null),
  ((select id from public.proyectos where nombre='WCF2'), null, 'Aprobación de los ajustes de inventarios', null, null, 'DESARROLLADO', 'Francisco Martinez', null, null, '2026-10-10', null, null),
  ((select id from public.proyectos where nombre='WCF2'), null, 'Ajuste de inventario que integre de WCF2 a SIESA', null, null, 'EXPLICACIÓN', 'Francisco Martinez', 'Cesar Clavijo', null, '2026-10-10', null, null),
  ((select id from public.proyectos where nombre='WCF2'), null, 'Validar contingencia WCF2 => imprimir por BT', null, null, 'PENDIENTE', 'Francisco Martinez', null, null, null, null, null),
  ((select id from public.proyectos where nombre='WCF2'), null, 'Credenciales o password manager', null, null, 'HECHO', 'Francisco Martinez', null, null, '2026-08-31', null, 'Agendar capacitación'),
  ((select id from public.proyectos where nombre='WCF2'), null, 'Mejorar en la carga del archivo plano de devoluciones', null, null, 'HECHO', 'Francisco Martinez', null, null, '2026-09-30', null, null),
  ((select id from public.proyectos where nombre='WCF2'), null, 'Mejorar en el carga del archivo plano de despachos', null, null, 'HECHO', 'Francisco Martinez', null, null, '2026-09-30', null, null),
  ((select id from public.proyectos where nombre='WCF2'), null, 'reubicar pero con autorización desde la ubicación de tránsito', null, null, 'HECHO', 'Francisco Martinez', null, null, null, null, null),
  ((select id from public.proyectos where nombre='WCF2'), null, 'mover o dar salida de folios que ya no están utilizando por regularización', null, null, 'HECHO', 'Francisco Martinez', null, null, null, null, 'Se aplicó en los almacenes 10, 02, 17 y 06'),
  ((select id from public.proyectos where nombre='WCF2'), null, 'al escaner el folio en la recepción de una requisicion que salte automaticamente al de la ubicación', null, null, 'HECHO', 'Francisco Martinez', null, null, null, null, null),
  ((select id from public.proyectos where nombre='WCF2'), null, 'permitir recibir requisiones sin necesidad de escanear con aprobación del jefe', null, null, 'HECHO', 'Francisco Martinez', null, null, null, null, null),
  ((select id from public.proyectos where nombre='WCF2'), null, 'Devolución desde CEDI a planta', 'Objetivo Variable Septiembre', 'Octubre', 'PENDIENTE', 'Francisco Martinez', null, null, null, null, 'Pendiente validarlo en producción'),
  ((select id from public.proyectos where nombre='WCF2'), null, 'Qué hacer en el caso cuando una estiba llega sin folio', null, null, 'EXPLICACIÓN', 'Francisco Martinez', null, null, null, null, 'Se sugiere generar espacio con opereaciones planta para implementar el plan B'),
  ((select id from public.proyectos where nombre='WCF2'), null, 'En la recepción de requisiciones, permitir reubicar pistoleando varios folios y permitiendo asignar una misma ubicación', null, null, 'HECHO', 'Francisco Martinez', null, null, null, null, null),
  ((select id from public.proyectos where nombre='WCF2'), 'CEDIS', 'Después de cargar el despacho de todo lo que tiene cargue, para asegurar que si se facturo todo se debe compara y hacer la devolución de la ruptura de stock', null, null, 'PENDIENTE', 'Francisco Martinez', null, null, null, null, 'Se requiere mas detalle para entender el requerimiento'),
  ((select id from public.proyectos where nombre='WCF2'), null, 'Permitir escanear una ubicación una sola vez y luego escanear múltiples folios de forma continua, para agilizar el proceso de inventario. El sistema debe validar en tiempo real que cada folio pertenezca a la ubicación escaneada.', null, '1. Escaneo Inicial: El sistema debe solicitar y permitir el escaneo de una "Ubicación".

2. Escaneo Continuo: Una vez fijada la ubicación, el sistema habilitará el escaneo múltiple y continuo de "Folios".

3. Validación de Pertenencia: Por cada folio escaneado, el sistema validará internamente si está registrado en la ubicación fijada en el paso 1.

4. Manejo de Excepciones (Folio no corresponde): Si el sistema detecta que el folio escaneado pertenece a una ubicación diferente (o no está en la actual), debe detener el escaneo y mostrar una alerta informativa al usuario.

5. Acción de Reubicación Sugerida: Junto con la alerta del paso 4, el sistema debe mostrar un mensaje sugiriendo la reubicación (Ej. "El folio [X] pertenece a la ubicación [Y]. ¿Desea reubicarlo a la ubicación actual [Z]?"). Si el usuario acepta, el sistema ejecutará la reubicación forma automática.', 'HECHO', 'Francisco Martinez', null, null, null, null, null),
  ((select id from public.proyectos where nombre='WCF2'), null, 'En despachos T2, permitir procesar tanto por selección como en masivo los prepicking listos', null, null, 'HECHO', 'Francisco Martinez', null, null, null, null, null),
  ((select id from public.proyectos where nombre='WCF2'), null, 'Crear permiso por almacen para habilitar/deshabilitar la creación de folios de regularización para los prefijos PTE y MER', null, null, 'HECHO', 'Francisco Martinez', null, null, null, null, null),
  ((select id from public.proyectos where nombre='WCF2'), null, 'Integración del movimiento a la zona de Mermas y bajas en WCF2 con siesa // por el momento puede utilizarse con una ubicación de salidas que afecte el paquete', null, 'Hoy la operacion realiza movimientos del 99 o 16 al 03 en el momento que calidad aprueba mediante un formato llamadao acta de bajas, y posterior a ellos costos realiza el movimiento del 03 al 04 y luego ejecuta la baja. 
Este movimiento se debe registrar en wcf2 para que todo el inventario cuadre con siesa tambien. 
movimirentoso en unidades y pacas', 'PENDIENTE', 'Francisco Martinez', null, null, null, null, null),
  ((select id from public.proyectos where nombre='WCF2'), null, 'Devolver de la zona de prepicking a almacenamiento esto aplica solo para estibas completas', null, null, 'HECHO', 'Francisco Martinez', null, null, null, null, null),
  ((select id from public.proyectos where nombre='WCF2'), null, 'Tomar el historico de la ultimas semanas para que sugiera enviar al prepicking', null, null, 'EXPLICACIÓN', 'Francisco Martinez', null, null, null, null, null),
  ((select id from public.proyectos where nombre='WCF2'), null, 'Incidencia actualización Siesa ( Buldock)', null, null, 'HECHO', 'Francisco Martinez', null, '2026-09-10', '2026-09-10', '2026-09-10', null),
  ((select id from public.proyectos where nombre='TAC Legal'), 'Legal', 'Flujos autorizaciones: modificación del flujo de aprobación por parte del equipo legal, sin que se dañe el contrato o se devuelva todo el flujo
Cancelar el flujo del contrato si se identifica que se tiene un correo, por parte de equipo de legal, pausar el flujo para modificar los datos y volver a iniciar el flujo', 'Requerimientos', 'Aclaración que no se debe modificar: No se puede cambiar en el camino el aprobador', 'HECHO', 'Francisco Martinez', 'Mayra', null, null, null, null),
  ((select id from public.proyectos where nombre='TAC Legal'), 'Legal', 'La verssión final del contrato llegue la versión final a todos y al firmante 
 o desde TAC se visualice solo lo que como solicitante genero y aprobo', 'Requerimientos', null, 'HECHO', 'Francisco Martinez', 'Mayra', null, null, null, null),
  ((select id from public.proyectos where nombre='TAC Legal'), 'Legal', 'La recepción de correos que sea solo cuando le toque firmar, y la versión final y el rechazo', 'Requerimientos', null, 'HECHO', 'Francisco Martinez', 'Mayra', null, null, null, null),
  ((select id from public.proyectos where nombre='TAC Legal'), 'Legal', 'Contrato pdf para firma y adicional que sea mas libre en pantillas', 'Requerimientos', null, 'HECHO', 'Francisco Martinez', 'Mayra', null, null, null, null),
  ((select id from public.proyectos where nombre='TAC Legal'), 'Legal', 'Contratos ya firmados , cargarlos', 'Requerimientos', null, 'PEND. VALIDACIÓN USUARIO', 'Francisco Martinez', 'Mayra', null, null, null, null),
  ((select id from public.proyectos where nombre='TAC Legal'), 'Legal', 'El buscador sea mas amigable ( palabras claves)', 'Requerimientos', 'Solo se vea activos y vigentes , no muestre los anulados', 'HECHO', 'Francisco Martinez', 'Mayra', null, null, null, null),
  ((select id from public.proyectos where nombre='TAC Legal'), 'Legal', 'Generar una llave general para no tener codigo de solicitud, codigo contrato, codigo firma', 'Requerimientos', 'Aclaración: No es viable la solicitud porque debe existir una llave para cada proceso', 'NO VIABLE', 'Francisco Martinez', 'Mayra', null, null, null, null),
  ((select id from public.proyectos where nombre='TAC Legal'), 'Legal', 'Indicador de Total contratos', 'Requerimientos', null, 'PENDIENTE', 'Francisco Martinez', 'Mayra', null, null, null, null),
  ((select id from public.proyectos where nombre='TAC Legal'), 'Legal', 'Opciones mas rapidas para ir a cada pantalla', 'Requerimientos', null, 'PENDIENTE', 'Francisco Martinez', 'Mayra', null, null, null, null),
  ((select id from public.proyectos where nombre='TAC Legal'), 'Legal', 'Resumen sobre cada contrato para no tener todo tan detallado ( solo con el resumen)', 'Requerimientos', null, 'PENDIENTE', 'Francisco Martinez', 'Mayra', null, null, null, null),
  ((select id from public.proyectos where nombre='TAC Legal'), 'Legal', 'Diseño del formato ( letras pequeñas, sobrepuestos)', 'Requerimientos', null, 'HECHO', 'Francisco Martinez', 'Mayra', null, null, null, null),
  ((select id from public.proyectos where nombre='TAC Legal'), 'Legal', 'Agregar campo de tercero en la exportación del reporte', 'Requerimientos', null, 'HECHO', 'Francisco Martinez', 'Mayra', null, null, null, null),
  ((select id from public.proyectos where nombre='PTA'), null, 'Crear flujos de aprobación según matriz compartida por auditoría', 'Requerimientos', null, 'PENDIENTE', 'Francisco Martinez', null, null, null, null, null),
  ((select id from public.proyectos where nombre='PTA'), 'Oracle', 'Buscar información de hector y la de smtih', 'Requerimientos', null, 'PENDIENTE', 'Francisco Martinez', null, null, null, null, null),
  ((select id from public.proyectos where nombre='TAC Legal'), 'Legal', 'Contratos compartidos con algunos usuarios por seguridad', 'Requerimientos', null, 'HECHO', 'Francisco Martinez', 'Mayra', null, null, null, null),
  ((select id from public.proyectos where nombre='PTA'), null, 'Agregar la solución en los errores como documentación al usuario. ejemplo la de cantidades de jarabe de la bodega', 'Requerimientos', null, 'PENDIENTE', 'Francisco Martinez', null, null, null, null, null),
  ((select id from public.proyectos where nombre='WCF2'), null, 'Lanzar Conector de OPs en planeación desde WCF2. Pendiente agendar meet con el equipo', 'Requerimientos', null, 'EXPLICACIÓN', 'Francisco Martinez', null, null, null, null, null),
  ((select id from public.proyectos where nombre='WCF2'), null, 'Plan de trabajo de implementación de WCF2 en Simijaca', 'Requerimientos', null, 'EXPLICACIÓN', 'Francisco Martinez', null, null, null, null, 'Sandra: Accesos de connekta'),
  ((select id from public.proyectos where nombre='PTA'), null, 'Validar cuantas de usuarios que ya no laboran en aje para inactivar', 'Requerimientos', null, 'PENDIENTE', 'Francisco Martinez', null, null, null, null, null),
  ((select id from public.proyectos where nombre='PTA'), null, 'Depuración de los campos de la interfaz del usuario', 'Objetivo Variable Octubre', 'Octubre', 'PENDIENTE', 'Leyla Gutierrez', null, null, null, null, null),
  ((select id from public.proyectos where nombre='PTA'), null, 'Hacer la interfaz de la intranet de todo nuestro entorno de Ajecolombia desde Odoo
y tambien agregar el directorio posterior al login', 'Objetivo Variable Octubre', 'Octubre', 'PENDIENTE', 'Leyla Gutierrez', null, null, null, null, null),
  ((select id from public.proyectos where nombre='PTA'), 'Odoo', 'Normalizar todo en mayuscula y sin tildes', 'Requerimientos', null, 'PENDIENTE', 'Leyla Gutierrez', null, null, null, null, null),
  ((select id from public.proyectos where nombre='PTA'), 'Odoo', 'Inactivación o activación de usuarios', 'Requerimientos', 'inactivación de usuarios 
dentro lo que vas a dejar se puede dejar que si el usuario intenta ingresar para activarse de nuevo , pida aprobación de los administradores o de quien quede asignado. Te lo dejo por si aplica esta opción.', 'PENDIENTE', 'Leyla Gutierrez', null, null, null, null, null),
  ((select id from public.proyectos where nombre='PTA'), null, 'Proyecto PROFAC Desarrollo de facturación de proveedores ( control de las facturas recibidas para gestionar la solicitud de compra) 
tipo de facturas', null, null, 'PENDIENTE', null, null, null, null, null, null),
  ((select id from public.proyectos where nombre='PTA'), null, 'Proyecto REDGASTOS:', 'Proyecto', null, 'PENDIENTE', null, null, null, null, null, null),
  ((select id from public.proyectos where nombre='PTA'), null, 'Proyecto PRESUPUESTOS CORPORATIVA', 'Proyecto', null, 'PENDIENTE', null, null, null, null, null, null),
  ((select id from public.proyectos where nombre='PTA'), null, 'Proyecto GENERICAJE', 'Proyecto', null, 'PENDIENTE', null, null, null, null, null, null),
  ((select id from public.proyectos where nombre='WCF2'), 'CALIDAD', 'Actas de Calidad', 'Requerimientos', null, 'PENDIENTE', 'Leyla Gutierrez', 'Lourdes Diomara Núñez Serrato', null, null, null, null),
  ((select id from public.proyectos where nombre='PTA'), null, 'Creación de items desde Odoo', 'Requerimientos', null, 'PENDIENTE', 'Francisco Martinez', 'Cesar Clavijo', null, null, null, null),
  ((select id from public.proyectos where nombre='WCF2'), 'CALIDAD', 'Bajas en wcf2', 'Requerimientos', null, 'PENDIENTE', 'Francisco Martinez', 'Cesar Clavijo', null, null, null, null),
  ((select id from public.proyectos where nombre='PTA'), null, 'TAC onboarding', 'Requerimientos', null, 'PENDIENTE', 'Francisco Martinez', 'Adriana Ramiez', null, null, null, null),
  ((select id from public.proyectos where nombre='WCF2'), 'CALIDAD', 'Calidad flujo de las bodegas del 02 al 89', null, null, 'PENDIENTE', null, 'Lourdes Diomara Núñez Serrato', null, null, null, null),
  ((select id from public.proyectos where nombre='WCF2'), 'CALIDAD', 'Calidad insumos', null, null, 'PENDIENTE', null, 'Lourdes Diomara Núñez Serrato', null, null, null, null),
  ((select id from public.proyectos where nombre='WCF2'), 'CEDIS', 'Integración de las devoluciones', null, null, 'PENDIENTE', null, null, null, null, null, 'Leyla: Agedar la reunión con Ximena'),
  ((select id from public.proyectos where nombre='WCF2'), 'CEDIS', 'Integración de los despachos', null, null, 'PENDIENTE', null, null, null, null, null, 'Leyla: Agedar la reunión con Michael'),
  ((select id from public.proyectos where nombre='WCF2'), 'PLANTA', 'Control de la entrada de mercaderias para no afectar el costo', null, null, 'PENDIENTE', null, null, null, null, null, null),
  ((select id from public.proyectos where nombre='PTA'), 'ADMINISTRACIÓN', 'Solicitudes de Viaje', null, null, 'PENDIENTE', null, null, null, null, null, null),
  ((select id from public.proyectos where nombre='PTA'), 'CHATBOT', 'Gestión de solicitudes, novedades de los clientes', null, null, 'PENDIENTE', null, null, null, null, null, null),
  ((select id from public.proyectos where nombre='TAC Legal'), null, 'Al descargar el reporte de contratos o data de contratos se incliyan los contratos externos', null, null, 'PENDIENTE', null, null, null, null, null, null),
  ((select id from public.proyectos where nombre='TAC Legal'), null, 'Formato de las vinculaciones de las solicitudes de contrato de transporte', null, null, 'PENDIENTE', null, null, null, null, null, null);

insert into public.indicadores (orden, objetivo, formula, peso, automatico) values
  (1, 'Nivel de servicio TI - PROYECTOS', '[(solicitudes no atendidas localmente + solicitudes atendidas localmente con violación del SLA + solicitudes atendidas localmente con violación de OLA)/(total solicitudes en SD)] - (Entregado por Corporativo Bimensualmente)', 0.2, false),
  (2, 'Gestion de Proyectos Sistemas de Información', '((# de hitos alcanzados a tiempo/# de hitos planificados en ese periodo)+(# de hitos entregados/# de hitos planificados))/2', 0.35, false),
  (3, 'Gestion de requerimientos Sistemas de Información', '#requerimientos entregados /#requerimientos proyectados', 0.25, true),
  (4, 'Gestion de Presupuesto TI', 'Gastos reales acumulados mes / Presupuesto acumulado aprobado mes', 0.2, false);

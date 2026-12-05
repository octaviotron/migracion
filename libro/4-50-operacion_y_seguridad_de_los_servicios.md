# Operación y Seguridad de los Servicios

Una vez migrados, los servicios deben operarse y protegerse. Este capítulo cierra la migración de los servicios con las prácticas de operación —monitoreo, respaldo y actualización— y de seguridad —endurecimiento—, enlazando con el diseño de seguridad de los escritorios.

## Monitoreo

Un servicio debe ser observado para saber que funciona y para detectar fallas antes de que afecten a los usuarios. El monitoreo recoge el estado de los equipos y de los servicios y alerta cuando algo sale de lo esperado.

Conviene definir de antemano qué se registra en cada servicio y a partir de qué nivel de severidad (por ejemplo, todo evento que iguale o supere el nivel de "advertencia"). A modo de guía: el directorio registra las autenticaciones y autorizaciones (quién, cuándo y desde qué equipo); la orquestación registra las tareas programadas, los archivos provistos y las configuraciones modificadas; y la cola de impresión registra los trabajos y las páginas impresas, por usuario.

Tan importante como registrar es definir qué se considera anormal: umbrales de uso (memoria, disco, carga) y de errores a partir de los cuales se dispara una alerta. La alerta debe llegar a una persona concreta, no quedarse en un panel que nadie mira.

Alternativas libres: SNORT, Cacti, Pandora, Nagios, Zabbix.

## Respaldo

El respaldo copia los datos y las configuraciones de manera periódica, para poder recuperarlos ante una falla, un error o un incidente. Un servicio sin respaldo es un servicio que no se puede recuperar.

Conviene respaldar tres cosas: el sistema operativo de cada servicio (mediante capturas o instantáneas que se renuevan con cada cambio importante de configuración), las bases de datos que usan los servicios y los registros de actividad (que pueden centralizarse en un servicio de registros). La regla 3-2-1 (tres copias, dos medios, una fuera del sitio) y los parámetros RPO y RTO descritos en La Estructura de los Servicios[^cap-15] aplican aquí.

Un respaldo que no se ha probado no es un respaldo: conviene ensayar periódicamente la restauración, para comprobar que efectivamente se puede volver atrás cuando haga falta. De poco sirve guardar copias que al momento de usarlas resultan incompletas o ilegibles.

## Actualizaciones de Seguridad

Como se indicó en Evaluar el Sistema Operativo y el Escritorio[^cap-12], se recomienda aplicar exclusivamente actualizaciones de seguridad y evaluar antes cualquier cambio de versión, para no comprometer la continuidad operativa.

Conviene establecer un procedimiento simple: aplicar las actualizaciones de seguridad tan pronto como estén disponibles, pero probándolas antes en el ambiente de certificación; y tratar cualquier cambio de versión como un proyecto aparte, que pasa por el mismo ciclo de prueba descrito en Pruebas de Migración[^cap-18].

## Endurecimiento

Los servicios deben exponer solo lo necesario. El endurecimiento consiste en:

*  Restringir los puertos a los servicios conocidos, cerrando todos los demás (ver la tabla de puertos en Diseño de Seguridad[^cap-16]).
*  Cifrar las comunicaciones (TLS) entre los servicios y con los clientes.
*  Otorgar los mínimos privilegios: cada servicio corre con los permisos que necesita y nada más.
*  Deshabilitar los servicios y componentes que no se usan, para reducir la superficie de ataque.

Las mismas consideraciones del capítulo Diseño de Seguridad[^cap-16] para los escritorios aplican a los servidores.

## Seguridad del Directorio

El controlador de dominio concentra las cuentas y las contraseñas; su seguridad es la seguridad de todos los servicios. La política de contraseñas (Kerberos) y la ausencia de usuarios locales descritas en Diseño de Seguridad[^cap-16] se materializan aquí, en el servicio de directorio.

Por su carácter crítico, el directorio merece atención especial: respaldo y réplicas al día, acceso administrativo restringido y auditado, y una vigilancia particular de sus registros. Si el directorio cae o se corrompe, todos los servicios que dependen de él caen con él.

## Parametrización y Afinamiento

Puesta la migración en marcha, conviene una etapa de ajuste fino: observar el comportamiento real de los servicios y de los escritorios y corregir lo que haga falta. Es el momento de:

*  Ajustar la capacidad de cada servicio a la demanda real (memoria, almacenamiento, réplicas), tomando como punto de partida los valores de la etapa de diseño.
*  Afinar la experiencia del escritorio: el tema visual, los atajos de teclado, las aplicaciones del menú y el comportamiento del navegador de archivos, a partir de las incidencias reportadas por los usuarios.
*  Resolver las excepciones: el respaldo del sistema, la creación de la semilla y cualquier ajuste pendiente de la integración con el directorio.

Este afinamiento se alimenta de la documentación y del reporte de incidencias, y prepara el terreno para escalar la migración al resto de la organización.


______________

[^cap-15]: ver el capítulo 15 — La Estructura de los Servicios
[^cap-12]: ver el capítulo 12 — Evaluar el Sistema Operativo y el Escritorio
[^cap-18]: ver el capítulo 18 — Pruebas de Migración
[^cap-16]: ver el capítulo 16 — Diseño de Seguridad

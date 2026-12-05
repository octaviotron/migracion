# Evaluar los Servicios de Aplicación

Los servicios de aplicación prestan funciones directamente a los usuarios y se apoyan sobre los servicios de infraestructura. Para cada uno existen varias alternativas libres; se recomienda evaluarlas con el método del capítulo El Método de Evaluación[^cap-11]: categorías (con pesos) y funciones o sub-criterios (con pesos), puntuación en escala de 1 a 7 y ponderación.

Como en el caso de los servicios de infraestructura, aquí no se muestran datos reales: las categorías y los pesos que se presentan son valores de referencia, que cada organización debe revisar y adaptar según su propio criterio, a la luz de las particularidades y consideraciones que surgen del levantamiento de información y de las características propias de su ecosistema tecnológico.

## Correo Electrónico

El correo es uno de los servicios más sensibles: contiene la comunicación de la organización y suele ser el más difícil de migrar por el volumen de datos históricos. Las alternativas libres cubren tanto el envío y recepción como la agenda y los contactos.

Alternativas libres: Zimbra, Kolab, SoGo, Horde, Citadel.

**Categorías y sub-criterios para evaluar**

| Categoría | Peso |
|---|---|
| Funcionalidad | 25% |
| Seguridad | 25% |
| Integración | 20% |
| Administración | 15% |
| Escalabilidad | 15% |
| **Total** | **100%** |

| Categoría | Sub-criterio | Peso |
|---|---|---|
| Funcionalidad | Correo (IMAP/SMTP) | 30% |
| Funcionalidad | Agenda y contactos | 30% |
| Funcionalidad | Webmail | 20% |
| Funcionalidad | Compartir calendarios y carpetas | 20% |
| Seguridad | Cifrado de conexiones (TLS) | 30% |
| Seguridad | Antispam y antivirus | 30% |
| Seguridad | Autenticación y filtrado de mensajes | 40% |
| Integración | Integración con el directorio (LDAP) | 40% |
| Integración | Clientes de escritorio | 30% |
| Integración | Migración de buzones existentes | 30% |
| Administración | Gestión de usuarios y dominios | 40% |
| Administración | Respaldo de buzones | 30% |
| Administración | Monitoreo | 30% |
| Escalabilidad | Volumen de buzones | 40% |
| Escalabilidad | Alta disponibilidad | 30% |
| Escalabilidad | Concurrencia de usuarios | 30% |

## Web

El servicio web publica los sitios internos o públicos de la organización.

Alternativas libres: Apache, Nginx, Lighttpd.

**Categorías y sub-criterios para evaluar**

| Categoría | Peso |
|---|---|
| Funcionalidad | 25% |
| Rendimiento | 25% |
| Seguridad | 25% |
| Administración | 15% |
| Comunidad y Documentación | 10% |
| **Total** | **100%** |

| Categoría | Sub-criterio | Peso |
|---|---|---|
| Funcionalidad | Soporte de lenguajes (PHP, Python, etc.) | 40% |
| Funcionalidad | Módulos y extensiones | 30% |
| Funcionalidad | Sitios virtuales (*virtual hosts*) | 30% |
| Rendimiento | Conexiones concurrentes | 40% |
| Rendimiento | Servicio de contenido estático | 30% |
| Rendimiento | Uso de recursos | 30% |
| Seguridad | TLS y cifrado | 40% |
| Seguridad | Control de acceso | 30% |
| Seguridad | Actualizaciones de seguridad | 30% |
| Administración | Configuración y despliegue | 40% |
| Administración | Integración con orquestación | 30% |
| Administración | Registro y monitoreo | 30% |
| Comunidad y Documentación | Documentación | 40% |
| Comunidad y Documentación | Comunidad activa | 30% |
| Comunidad y Documentación | Soporte comercial | 30% |

## Bases de Datos

Las bases de datos almacenan la información estructurada de los sistemas de información de la organización. Migrarlas requiere atender los formatos y los motores que usan los sistemas que las consumen.

Alternativas libres: PostgreSQL, MariaDB, MySQL.

**Categorías y sub-criterios para evaluar**

| Categoría | Peso |
|---|---|
| Funcionalidad | 25% |
| Rendimiento y Escalabilidad | 25% |
| Seguridad | 20% |
| Integración | 15% |
| Administración | 15% |
| **Total** | **100%** |

| Categoría | Sub-criterio | Peso |
|---|---|---|
| Funcionalidad | Tipos de datos y SQL estándar | 30% |
| Funcionalidad | Vistas, procedimientos y disparadores | 30% |
| Funcionalidad | Replicación | 20% |
| Funcionalidad | Particionado | 20% |
| Rendimiento y Escalabilidad | Consultas concurrentes | 40% |
| Rendimiento y Escalabilidad | Manejo de grandes volúmenes de datos | 30% |
| Rendimiento y Escalabilidad | Uso de recursos | 30% |
| Seguridad | Cifrado en reposo y en tránsito | 40% |
| Seguridad | Control de acceso y roles | 30% |
| Seguridad | Auditoría | 30% |
| Integración | Compatibilidad con los sistemas que la consumen | 40% |
| Integración | Migración de datos existentes | 30% |
| Integración | Conectores y lenguajes soportados | 30% |
| Administración | Respaldo y recuperación | 40% |
| Administración | Monitoreo y ajuste | 30% |
| Administración | Alta disponibilidad | 30% |

## Mensajería Instantánea

La mensajería interna permite la comunicación en tiempo real entre los usuarios de la organización.

Alternativas libres: OpenFire, eJabberd, Jabberd14, Metronome IM, Prosody, Tigase.

**Categorías y sub-criterios para evaluar**

| Categoría | Peso |
|---|---|
| Funcionalidad | 30% |
| Integración | 20% |
| Seguridad | 20% |
| Administración | 15% |
| Comunidad y Documentación | 15% |
| **Total** | **100%** |

| Categoría | Sub-criterio | Peso |
|---|---|---|
| Funcionalidad | Mensajería individual y grupal | 30% |
| Funcionalidad | Salas de chat | 30% |
| Funcionalidad | Presencia y estado | 20% |
| Funcionalidad | Transferencia de archivos | 20% |
| Integración | Protocolo XMPP | 40% |
| Integración | Integración con el directorio | 30% |
| Integración | Clientes disponibles | 30% |
| Seguridad | Cifrado de mensajes | 40% |
| Seguridad | Autenticación | 30% |
| Seguridad | Control de acceso | 30% |
| Administración | Gestión de usuarios | 40% |
| Administración | Monitoreo | 30% |
| Administración | Respaldo | 30% |
| Comunidad y Documentación | Documentación | 40% |
| Comunidad y Documentación | Comunidad activa | 30% |
| Comunidad y Documentación | Actualizaciones | 30% |

## Videoconferencia

La videoconferencia permite reuniones a distancia.

Alternativas libres: Jitsi, OpenMeeting, Jami.

**Categorías y sub-criterios para evaluar**

| Categoría | Peso |
|---|---|
| Funcionalidad | 30% |
| Rendimiento | 25% |
| Seguridad | 20% |
| Integración | 15% |
| Comunidad y Documentación | 10% |
| **Total** | **100%** |

| Categoría | Sub-criterio | Peso |
|---|---|---|
| Funcionalidad | Videoconferencia multipunto | 40% |
| Funcionalidad | Compartir pantalla | 30% |
| Funcionalidad | Chat y grabación | 30% |
| Rendimiento | Calidad de audio y video | 40% |
| Rendimiento | Escalabilidad de participantes | 30% |
| Rendimiento | Uso de ancho de banda | 30% |
| Seguridad | Cifrado de la comunicación | 40% |
| Seguridad | Autenticación de participantes | 30% |
| Seguridad | Control de la sala | 30% |
| Integración | Funciona desde el navegador | 40% |
| Integración | Integración con la mensajería | 30% |
| Integración | Autenticación con el directorio | 30% |
| Comunidad y Documentación | Documentación | 40% |
| Comunidad y Documentación | Comunidad activa | 30% |
| Comunidad y Documentación | Soporte comercial | 30% |


______________

[^cap-11]: ver el capítulo 11 — El Método de Evaluación

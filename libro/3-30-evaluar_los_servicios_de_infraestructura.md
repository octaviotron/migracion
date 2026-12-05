# Evaluar los Servicios de Infraestructura

Los servicios de infraestructura sostienen la red y a los demás servicios. Migrarlos primero despeja el camino para el resto. Cada alternativa se evalúa con el método descrito en el capítulo El Método de Evaluación[^cap-11]: se definen categorías (con pesos) y, dentro de cada una, funciones o sub-criterios (con pesos), se puntúa cada uno en la escala de 1 a 7 y se pondera el resultado.

Al igual que la elección del sistema operativo y el escritorio, algunos servicios —el directorio, la impresión y la orquestación— muestran el resultado real de una migración como ejemplo. Para los demás, las categorías y los pesos que se presentan son valores de referencia: cada organización debe revisarlos y adaptarlos según su propio criterio, a la luz de las particularidades y consideraciones que surgen del levantamiento de información y de las características propias de su ecosistema tecnológico.

## Resolución de Nombres (DNS) y Asignación de Direcciones (DHCP)

El DNS traduce los nombres de los equipos en direcciones de red; el DHCP asigna esas direcciones automáticamente a cada equipo que se conecta. Ambos son la base sobre la que se asientan los demás servicios.

Alternativas libres: BIND, PowerDNS, dnsmasq, Kea.

**Categorías y sub-criterios para evaluar**

| Categoría | Peso |
|---|---|
| Funcionalidad | 30% |
| Seguridad | 20% |
| Rendimiento y Escalabilidad | 15% |
| Administración y Automatización | 20% |
| Comunidad y Documentación | 15% |
| **Total** | **100%** |

| Categoría | Sub-criterio | Peso |
|---|---|---|
| Funcionalidad | Soporte de zonas y registros DNS | 30% |
| Funcionalidad | Asignación DHCP (rangos y reservas) | 30% |
| Funcionalidad | Actualización dinámica (DDNS) | 20% |
| Funcionalidad | Soporte de IPv6 | 20% |
| Seguridad | DNSSEC | 40% |
| Seguridad | Control de acceso y vistas | 30% |
| Seguridad | Mitigación de envenenamiento de caché | 30% |
| Rendimiento y Escalabilidad | Consultas resueltas por segundo | 40% |
| Rendimiento y Escalabilidad | Manejo de zonas extensas | 30% |
| Rendimiento y Escalabilidad | Replicación maestro/esclavo | 30% |
| Administración y Automatización | Gestión por línea de comandos y API | 40% |
| Administración y Automatización | Integración con orquestación | 30% |
| Administración y Automatización | Respaldo y restauración | 30% |
| Comunidad y Documentación | Documentación disponible | 40% |
| Comunidad y Documentación | Comunidad activa | 30% |
| Comunidad y Documentación | Soporte comercial | 30% |

## Directorio y Autenticación

El directorio centraliza las cuentas de usuario y su autenticación. Como se describió en La Estructura de los Servicios[^cap-15] y en Diseño de Seguridad[^cap-16], es el servicio del que dependen los escritorios y el acceso a los demás servicios.

Alternativas libres: FreeIpa, OpenLDAP, Samba4.

**Categorías y sub-criterios para evaluar**

| Categoría | Peso |
|---|---|
| Funcionalidad | 25% |
| Seguridad | 25% |
| Integración | 20% |
| Administración | 15% |
| Comunidad y Documentación | 15% |
| **Total** | **100%** |

| Categoría | Sub-criterio | Peso |
|---|---|---|
| Funcionalidad | Autenticación centralizada | 30% |
| Funcionalidad | Autorización por grupos y permisos | 30% |
| Funcionalidad | Políticas y control de acceso | 20% |
| Funcionalidad | Protocolos soportados (LDAP, Kerberos) | 20% |
| Seguridad | Kerberos y cifrado | 40% |
| Seguridad | Control de acceso granular | 30% |
| Seguridad | Auditoría de accesos | 30% |
| Integración | Integración con escritorios GNU/Linux | 40% |
| Integración | Integración con correo y archivos | 30% |
| Integración | Compatibilidad con clientes existentes | 30% |
| Administración | Gestión de usuarios y grupos | 40% |
| Administración | Herramientas de administración | 30% |
| Administración | Replicación y alta disponibilidad | 30% |
| Comunidad y Documentación | Documentación | 40% |
| Comunidad y Documentación | Comunidad activa | 30% |
| Comunidad y Documentación | Soporte comercial | 30% |

**Resultado de una evaluación real**

En una migración real se compararon las tres alternativas según la presencia de las características fundamentales de un controlador de dominio:

| Producto | Árbol LDAP | PKI | Kerberos | DNS | Confianza con AD |
|---|---|---|---|---|---|
| Samba 4 | Sí | No | Sí | No | Sí |
| FreeIPA | Sí | Sí | Sí | Sí | Sí |
| OpenLDAP | No | No | No | No | No |

FreeIPA fue el único que integró todos los componentes necesarios (LDAP, Kerberos, PKI, DNS y confianza con Active Directory) y resultó seleccionado como controlador de dominio.

## Archivos Compartidos

El servicio de archivos permite guardar y compartir documentos en la red, de manera centralizada y con respaldo. Sustituye a las carpetas compartidas privativas.

Alternativas libres: NFS, Samba.

**Categorías y sub-criterios para evaluar**

| Categoría | Peso |
|---|---|
| Funcionalidad | 25% |
| Rendimiento | 20% |
| Seguridad | 25% |
| Integración | 15% |
| Administración | 15% |
| **Total** | **100%** |

| Categoría | Sub-criterio | Peso |
|---|---|---|
| Funcionalidad | Protocolos soportados (NFS, SMB/CIFS) | 40% |
| Funcionalidad | Permisos y listas de control (ACL) | 30% |
| Funcionalidad | Cuotas y límites de almacenamiento | 30% |
| Rendimiento | Velocidad de transferencia | 40% |
| Rendimiento | Concurrencia de usuarios | 30% |
| Rendimiento | Escalabilidad del almacenamiento | 30% |
| Seguridad | Cifrado en tránsito | 40% |
| Seguridad | Integración con el directorio | 30% |
| Seguridad | Control de acceso | 30% |
| Integración | Montaje en escritorios GNU/Linux | 40% |
| Integración | Interoperabilidad con clientes Windows | 30% |
| Integración | Integración con el respaldo | 30% |
| Administración | Gestión y monitoreo | 40% |
| Administración | Respaldo y recuperación | 30% |
| Administración | Alta disponibilidad | 30% |

## Impresión en Red

El servicio de impresión centraliza las impresoras y las comparte con todos los escritorios. En Software Libre el estándar es CUPS.

Alternativas libres: CUPS.

**Categorías y sub-criterios para evaluar**

| Categoría | Peso |
|---|---|
| Funcionalidad | 30% |
| Compatibilidad de Hardware | 30% |
| Seguridad | 15% |
| Administración | 15% |
| Comunidad y Documentación | 10% |
| **Total** | **100%** |

| Categoría | Sub-criterio | Peso |
|---|---|---|
| Funcionalidad | Gestión de colas de impresión | 30% |
| Funcionalidad | Protocolos soportados (IPP) | 30% |
| Funcionalidad | Control de acceso por usuario | 20% |
| Funcionalidad | Contabilidad y cuotas | 20% |
| Compatibilidad de Hardware | Drivers para las impresoras existentes | 60% |
| Compatibilidad de Hardware | Funciones de impresión (doble cara, etc.) | 40% |
| Seguridad | Cifrado de trabajos | 40% |
| Seguridad | Autenticación de usuarios | 30% |
| Seguridad | Control de acceso a las colas | 30% |
| Administración | Gestión centralizada | 40% |
| Administración | Integración con el directorio | 30% |
| Administración | Monitoreo de colas | 30% |
| Comunidad y Documentación | Documentación | 40% |
| Comunidad y Documentación | Comunidad activa | 30% |
| Comunidad y Documentación | Actualizaciones | 30% |

**Resultado de una evaluación real**

En una migración real las dos alternativas disponibles se compararon así:

| Producto | Interfaz gráfica | Integración con Cinnamon | IPP | LDAP |
|---|---|---|---|---|
| LPRng | No | No | No | No |
| CUPS | Sí | Sí | Sí | Sí |

CUPS reunió todas las características necesarias (interfaz gráfica, integración con el escritorio, protocolo IPP y autenticación LDAP) y resultó seleccionado. Su única alternativa vigente, LPRng, está inactiva desde hace años y se descartó.

## Servicios de Red y Cortafuegos

Los servicios de red administran el tráfico y protegen la red. Incluyen el enrutamiento, el cortafuegos y los servicios de borde.

Alternativas libres: NethServer, pfSense OPNSense, IPFire, Smoothwall, Zero Shell.

**Categorías y sub-criterios para evaluar**

| Categoría | Peso |
|---|---|
| Funcionalidad | 25% |
| Seguridad | 30% |
| Rendimiento | 20% |
| Administración | 15% |
| Comunidad y Documentación | 10% |
| **Total** | **100%** |

| Categoría | Sub-criterio | Peso |
|---|---|---|
| Funcionalidad | Cortafuegos y filtrado de paquetes | 30% |
| Funcionalidad | Enrutamiento y NAT | 30% |
| Funcionalidad | Servicios de borde (VPN, proxy) | 40% |
| Seguridad | Inspección y detección de intrusiones | 40% |
| Seguridad | VPN y cifrado | 30% |
| Seguridad | Registro y auditoría | 30% |
| Rendimiento | Rendimiento de reenvío | 40% |
| Rendimiento | Concurrencia de conexiones | 30% |
| Rendimiento | Latencia | 30% |
| Administración | Interfaz de gestión | 40% |
| Administración | Automatización | 30% |
| Administración | Respaldos de configuración | 30% |
| Comunidad y Documentación | Documentación | 40% |
| Comunidad y Documentación | Comunidad activa | 30% |
| Comunidad y Documentación | Soporte comercial | 30% |

## Orquestación y Automatización

La orquestación administra centralizadamente los escritorios: provee el software a usuarios y grupos, aplica configuraciones masivas, programa tareas y permite el soporte remoto. Es el servicio que hace sostenible el cambio: sin él, cada ajuste habría que repetirlo equipo por equipo.

Alternativas libres: Puppet, Ansible, Chef, SaltStack.

**Categorías y sub-criterios para evaluar**

| Categoría | Peso |
|---|---|
| Funcionalidad | 30% |
| Integración | 25% |
| Administración | 25% |
| Comunidad y Documentación | 20% |
| **Total** | **100%** |

| Categoría | Sub-criterio | Peso |
|---|---|---|
| Funcionalidad | Provisión de software por plantillas | 30% |
| Funcionalidad | Gestión de configuraciones | 30% |
| Funcionalidad | Tareas programadas | 20% |
| Funcionalidad | Soporte remoto | 20% |
| Integración | Soporte de GNU/Linux y Windows | 40% |
| Integración | Integración con el directorio | 30% |
| Integración | Interfaz gráfica de administración | 30% |
| Administración | Uso de un agente en cada cliente | 40% |
| Administración | Recetas o guiones de automatización | 30% |
| Administración | Monitoreo de los nodos | 30% |
| Comunidad y Documentación | Documentación | 40% |
| Comunidad y Documentación | Comunidad activa | 30% |
| Comunidad y Documentación | Soporte comercial | 30% |

**Resultado de una evaluación real**

En una migración real se compararon las tres alternativas más usadas:

| Producto | Agente | GNU/Linux | Windows | Interfaz gráfica |
|---|---|---|---|---|
| Ansible | No | Sí | Sí | Sí |
| Chef | No | Sí | Sí | Sí |
| Puppet | Sí | Sí | Sí | Sí |

La evaluación preliminar no arrojó un factor determinante, así que la elección se dejó a la etapa de pruebas, donde Puppet (junto a una interfaz de administración como Foreman) resultó el de mejor funcionamiento y menor complejidad de administración.


______________

[^cap-11]: ver el capítulo 11 — El Método de Evaluación
[^cap-15]: ver el capítulo 15 — La Estructura de los Servicios
[^cap-16]: ver el capítulo 16 — Diseño de Seguridad

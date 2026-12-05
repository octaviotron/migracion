# El Software: Levantamiento y Clasificación

Con el fin de conocer a fondo la cantidad de sistemas utilizados, se debe identificar y de ser posible hacer un análisis completo de cada uno de los programas instalados en el equipo de cada escritorio de trabajo en la organización. Asimismo identificar y describir con la mayor cantidad de detalle posible cada uno de los servicios en red con los cuales se integran los usuarios.

## Levantamiento de Información

De cada programa o componente se recomienda contar con la siguiente información básica:

*  Nombre de quién desarrolla el producto, marca o casa de software
*  Nombre del Software
*  Versión exacta (con todos sus dígitos y siglas)
*  Lenguaje de programación o IDE con el cual fue desarrollado (opcional, pero muy útil)
*  Licencia de uso, copia, modificación y redistribución del Software (compatibilidad con la Licencia GPL)
*  Existencia de alguna condición especial sobre la actualización de los datos con los que funciona el programa (ejemplo: precio de materiales de construcción o listas negras de IPs)
*  Sistema Operativo (versión exacta) donde funciona actualmente
*  Sistemas Operativos y versiones donde también puede instalarse
*  Vigencia de contrato de uso, soporte y actualizaciones
*  Cantidad de usuarios que lo requieren instalado y configurado sus escritorios
*  Nivel de dependencia para la continuidad operativa o desempeño de algún proceso importante en la organización (del 1 al 5 donde 1 es sin impacto alguno)

## Clasificación del Software

La identificación previa del universo de programas y sistemas permitirá clasificar cada componente de software existente y el criterio de mayor importancia para agruparlo es según su condición para ser migrado, a saber:

## Software Descartable

La primera condición que se debe observar en cualquier software es si tiene pertinencia o no en un proceso de migración. Hay componentes de software que deben ser excluidos e ignorados en las posteriores actividades. Es el caso de Defragmentadores, Editores de Registro, Limpiadores del Disco y demás herramientas que no aplican ni se requieren en GNU/Linux.

Otro caso es el de los AntiVirus. Si bien es cierto que existe código malicioso que puede afectar la seguridad de un usuario, en GNU/Linux no existen "programas que se ejecutan invisiblemente, se instalan en el sistema y se replican infectando a otros usuarios". Los antivirus desarrollados para GNU/Linux se usan principalmente para analizar y revisar archivos destinados a usuarios de Windows en servicios como correo electrónico o volúmenes con carpetas compartidas en red. 

Finalmente, la lista de software existente en los escritorios de trabajo podrá contener elementos como juegos que seguramente no requerirán migrarse (salvo en excepciones como en escritorios destinados al uso de niños o terapias cognitivas) así como otros componentes descartables para el resto del proceso como malware, spyware, virus, troyanos y demás elementos similares. 

## Software Libre

Es bastante frecuente que existan componentes de Software Libre usados en los sistemas, lo cual requiere poca o ninguna atención especial a la hora de usarlos posteriormente en un escritorio migrado al Sistema Operativo GNU/Linux. Un caso insigne es el navegador web (Firefox) o reproductores multimedia (VLC).

## Software Compatible

Existen casos donde no es necesario o al menos no es obligatorio evaluar una alternativa que sustituya alguna herramienta o programa pues estos pueden ser instalados en GNU/Linux ofreciendo las mismas funcionalidades, mostrando los mismos elementos de su interfaz gráfica.

Existen muchas herramientas que tienen disponibles versiones ejecutables o instaladores para GNU/Linux, como aplicaciones de comunicación para Telegram o para servicios de videoconferencias.

Esta categoría sólo requiere una prueba que confirme la compatibilidad del instalador con la distribución usada y que verifique su correcto funcionamiento.

## Software Sustituible

Esta categoría comprende los programas que aunque no están disponibles para instalarse y funcionar en GNU/Linux, tienen un sustituto que puede leer algún tipo de archivo en común del Software Privativo correspondiente. A veces el tipo de archivos nativos pueden ser procesados y en otras oportunidades se necesitará pasarlos a un formato intermedio para la conversión.

Es común que existan múltiples alternativas en Software Libre para implementar un sistema o para sustituir una herramienta. Como se expresó anteriormente, se recomienda evitar en lo posible escoger una u otra opción tomando en cuenta sólo el gusto o preferencia, así como sólo valorar la costumbre o dominio que se tenga con una de las posibles tecnologías.

Los componentes básicos de Software en una estación de trabajo o computador portátil —el Sistema Operativo, la Interfaz Gráfica de Escritorio (WM) y las herramientas básicas de escritorio— se evalúan con el método descrito en el capítulo El Método de Evaluación[^cap-11], y la elección concreta para esta migración se registra en el capítulo Evaluar el Sistema Operativo y el Escritorio[^cap-12].

## Software Migrable

Esta categoría agrupa aquellos programas que pueden sustituir los productos de Software Privativo, mayormente ofreciendo las mismas características funcionales, pero usando formatos o protocolos que no pueden interoperar con los programas o sistemas que se migrarán.

Es necesario generar una lista con aquellas alternativas en Software Libre que pueden servir como reemplazo y luego evaluar la mejor opción. A continuación un ejemplo de posibles sustitutos para algunos servicios comunes:

 | **Función**                       | **Opciones**                                                 | 
 | ------------                       | ------------                                                 | 
 | Virtualización                    | Xen, KVM/LibVirt, KVM/Proxmox, Docker, LXC                   | 
 | Servicios de Red                   | NethServer, pfSense OPNSense, IPFire, Smoothwall, Zero Shell | 
 | Correo Electrónico                | Zimbra, Kolab, SoGo, Horde, Citadel                          | 
 | Mensajería Instantánea           | OpenFire, eJabberd, Jabberd14, Metronome IM, Prosody, Tigase | 
 | VideoConferencia                   | Jitsi, OpenMeeting, Jami                                     | 
 | Autenticación y Autorización     | FreeIpa, OpenLDAP, Samba4                                    | 
 | Orquestación y Automatización IT | Puppet, Ansible, Chef, SaltStack                             | 
 | Impresión                         | CUPS                                                         | 
 | Monitoreo                          | SNORT, Cacti, Pandora, Nagios, Zabbix                        | 

Los servicios listados en esta tabla se desarrollan en los capítulos Evaluar los Servicios de Infraestructura[^cap-13] y Evaluar los Servicios de Aplicación[^cap-14], donde se describe cada uno con sus alternativas.

## Software Incompatible

El principal y mayor obstáculo que se encuentra ante una intención de migración a Software Libre es la dependencia con sistemas de información y programas informáticos que no satisfacen los requerimientos para poder ser sustituido por una alternativa libre.

En estos casos se proponen dos aproximaciones: WINE, una capa de compatibilidad que convierte las llamadas a las APIs de los binarios privativos en llamadas POSIX para ejecutarlos en GNU/Linux, y el servidor de aplicaciones, que sirve en red las ventanas de programas que sólo funcionan en Windows. Ambas se explican a detalle en el capítulo Aplicaciones Remotas[^cap-21].

**Cómo se reparte un levantamiento real**

Para dar una idea de las proporciones, en un levantamiento real de una institución de tamaño medio, tras normalizar y depurar el universo de programas instalados, la clasificación se repartió así: cerca de la mitad (52,8 %) contaba con alternativa en Software Libre que debía evaluarse o migrarse; un 7,3 % ya funcionaba en GNU/Linux sin más que instalarlo y configurarlo; un 14,6 % no tenía alternativa libre conocida y quedó como incompatible; y el 25,2 % restante resultó descartable, por ser herramientas que no aplican en GNU/Linux (defragmentadores, limpiadores, antivirus de escritorio) o por no ser necesarias en el nuevo entorno. Estos porcentajes varían de una organización a otra, pero muestran que la mayor parte del software sí tiene camino libre y que el bloque incompatible suele ser el más pequeño —y a la vez el que más atención merece—.

## Otros Criterios

Existen otros criterios para agrupar y separar el Software:

**Según su frecuencia e impacto de uso**
Determinado por la criticidad que representa para los procesos de la organización

*  **Software Común**: aquellos programas instalados en todos o casi todos los escritorios de trabajo y que se usan para desempeñar las tareas más frecuentes como ofimática, reproducción multimedia, navegación, etc.
*  **Software Destacado**: Herramientas informáticas que se usan en labores especiales, ya sea por un reducido grupo de usuarios o para un proceso de especial relevancia. Es el caso de los programas de diseño o desarrollo de software.
*  **Software Específico**: Programas poco comunes, cuya utilidad impacta procesos medulares de la organización. Es el caso de herramientas administrativas o sistemas de información para procesos profesionales de alto nivel.

**Según su disponibilidad del Código Fuente**

*  **Software Libre**: Su código fuente es compatible con la licencia GPL[^gpl]
*  **Producto Privativo**: Software comercial del cual no se tiene acceso al Código Fuente
*  **Desarrollo a la medida**: Software desarrollado para la organización por un tercero cuyo acceso al código fuente sea parcial o esté condicionado
*  **Desarrollo local**: Software desarrollado por la organización del cual se tenga acceso al código fuente y opcionalmente a su documentación

## Recuerda: la migración es a Software Libre

A lo largo de este levantamiento has clasificado cada programa según su condición para ser migrado.
Recuerda que el objetivo de toda esta tarea no es sustituir un programa por otro cualquiera, sino
que la organización quede usando Software Libre: programas que respeten las cuatro libertades
descritas en el capítulo Las Cuatro Libertades[^cap-2]. Sustituir un programa privativo por otro programa
privativo —aunque sea gratuito, más moderno o más barato— no es migrar, es cambiar de proveedor y
seguir atado a las mismas restricciones, la misma opacidad y las mismas puertas traseras que se
explicaron en El Software que no es Libre[^cap-3].

Por eso, cuando en tu clasificación aparezca un componente que no tiene alternativa libre, ese es
precisamente el que más atención merece: no lo descartes ni lo pases por alto, márcalo como
incompatible y resuélvelo con las aproximaciones descritas en este mismo capítulo (WINE o el
servidor de aplicaciones remotas), o prevé su convivencia temporal mientras dure la dependencia. La
meta es que cada pieza que quede corriendo en los escritorios respete las cuatro libertades; todo lo
demás es, en el mejor de los casos, una etapa intermedia del camino.


______________

[^cap-11]: ver el capítulo 11 — El Método de Evaluación
[^cap-12]: ver el capítulo 12 — Evaluar el Sistema Operativo y el Escritorio
[^cap-13]: ver el capítulo 13 — Evaluar los Servicios de Infraestructura
[^cap-14]: ver el capítulo 14 — Evaluar los Servicios de Aplicación
[^cap-21]: ver el capítulo 21 — Aplicaciones Remotas
[^gpl]: https://www.gnu.org/licenses/licenses.es.html
[^cap-2]: ver el capítulo 2 — Las Cuatro Libertades
[^cap-3]: ver el capítulo 3 — El Software que no es Libre

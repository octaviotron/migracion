# Los Servicios: Levantamiento y Clasificación

Así como se levantó la información del hardware y del software de los escritorios de trabajo, es necesario identificar y conocer cada servidor y cada servicio que opera en la red, con el objetivo de determinar cómo migrar cada uno de ellos a Software Libre.

## Levantamiento de los Servidores

De cada equipo que presta servicios en la red se recomienda contar con la siguiente información:

*  **Hardware**: el mismo detalle que se levantó para las estaciones de trabajo (ver El Hardware[^cap-7]):
    * Tarjeta Madre: marca y modelo.
    * Procesador o CPU: arquitectura, marca, modelo y serie.
    * Memoria RAM: cantidad en MB o GB y tipo.
    * Almacenamiento: capacidad y tipo (SATA, SAS, SSD, NVMe), y si está en RAID.
    * Tarjetas de Red: marca y modelo, cableadas e inalámbricas.
*  **Sistema Operativo**: versión exacta del sistema que corre actualmente y de los que puede soportar.
*  **Rol**: qué servicios presta (directorio, correo, archivos, web, bases de datos, etc.) y qué papel cumple en la red.
*  **Carga y capacidad**: número de usuarios o clientes que lo usan y recursos que consume (CPU, memoria, almacenamiento).
*  **Virtualización**: si es una máquina física o virtual y sobre qué hypervisor corre.

## Levantamiento de los Servicios

De cada servicio se recomienda registrar:

*  Nombre del servicio y del programa que lo provee (marca o casa de software).
*  Versión exacta (con todos sus dígitos y siglas).
*  Protocolos y puertos que usa.
*  Clientes que dependen de él y cantidad de usuarios.
*  Datos que almacena y dónde los guarda, para planificar su respaldo y su migración.
*  Nivel de dependencia para la continuidad operativa (del 1 al 5, donde 1 es sin impacto alguno).
*  Licencia y disponibilidad del código fuente.
*  Existencia de alternativas libres (ver El Software[^cap-8] y los capítulos Evaluar los Servicios de Infraestructura[^cap-13] y Evaluar los Servicios de Aplicación[^cap-14]).

## Clasificación

Una vez levantados, cada servicio se clasifica según su condición para migrar, del mismo modo en que se clasificó el software de escritorio (ver El Software[^cap-8]):

### Servicio Libre

El servicio ya corre sobre Software Libre: su programa, sus dependencias y los formatos y protocolos que usa son libres. Requiere poca o ninguna atención en la migración, pues sólo habrá que integrarlo con el resto de la plataforma. Es frecuente que una organización use ya servicios libres sin saberlo, como un servidor DNS con BIND o un sitio web servido por Apache.

### Servicio Sustituible

El servicio tiene una alternativa libre que puede leer sus datos o reemplazarlo de forma directa, sin perder información ni interrumpir la comunicación con el resto de la red. Basta con probar que la alternativa lee los datos existentes y cubre las mismas funciones. Es el caso de la mayoría de los servicios de archivos, correo o directorio, que hablan protocolos documentados (SMB/CIFS, IMAP, LDAP) y cuyos datos pueden trasladarse tal cual.

### Servicio Migrable

El servicio se sustituye por una alternativa libre, pero usa formatos o protocolos que no interoperan con los del reemplazo: los datos deben convertirse a un formato intermedio antes de migrarse. Requiere más trabajo que el anterior —planificar la conversión y verificar que nada se pierda—, pero es un camino conocido y transitable. El capítulo Formatos y Protocolos[^cap-10] describe esta conversión.

### Servicio Incompatible

El servicio no tiene alternativa libre que lo sustituya. Es el mayor obstáculo de una migración y merece la mayor atención: no se descarta ni se pasa por alto. Se resuelve manteniéndolo de forma temporal o permanente (ver Aplicaciones Remotas[^cap-21]) o conviviendo con él mientras dure la dependencia, como se prevé en el plan de ejecución.

## Otros Criterios

Además de la condición para migrar, conviene agrupar los servicios según su papel en la red, porque ese papel fija el orden en que se migran:

*  **Servicios de Infraestructura**: los que sostienen la red misma y a los demás servicios —resolución de nombres (DNS), asignación de direcciones (DHCP), directorio, archivos compartidos e impresión en red—. Se migran primero.
*  **Servicios de Aplicación**: los que prestan funciones directamente a los usuarios —correo, web, bases de datos, mensajería y videoconferencia—. Se apoyan sobre los de infraestructura y se migran después.

Esta separación y sus consecuencias para el orden de la migración se desarrollan en el capítulo La Estructura de los Servicios[^cap-15], y las alternativas de cada servicio se evalúan con el método descrito en El Método de Evaluación[^cap-11] en los capítulos Evaluar los Servicios de Infraestructura[^cap-13] y Evaluar los Servicios de Aplicación[^cap-14].


______________

[^cap-7]: ver el capítulo 7 — El Hardware: Levantamiento y Clasificación
[^cap-8]: ver el capítulo 8 — El Software: Levantamiento y Clasificación
[^cap-13]: ver el capítulo 13 — Evaluar los Servicios de Infraestructura
[^cap-14]: ver el capítulo 14 — Evaluar los Servicios de Aplicación
[^cap-10]: ver el capítulo 10 — Formatos y Protocolos
[^cap-21]: ver el capítulo 21 — Aplicaciones Remotas
[^cap-15]: ver el capítulo 15 — La Estructura de los Servicios
[^cap-11]: ver el capítulo 11 — El Método de Evaluación

# La Estructura de los Servicios

Antes de migrar los servicios, conviene dibujar su mapa: cómo se organizan, de qué dependen unos de otros y cuáles son los que sostienen a los demás. Este capítulo describe la estructura típica de los servicios de una organización y su relación con el diseño de arquitectura y de seguridad. Tener este mapa claro permite decidir el orden de la migración: se comienza por lo que sostiene al resto.

## El Directorio Central

En la mayoría de las organizaciones existe un servicio que centraliza la identidad de los usuarios: el controlador de dominio. Él guarda las cuentas, las contraseñas y los permisos, y los demás servicios le preguntan a él quién es cada usuario.

**Por qué centralizar la identidad**

Centralizar la identidad en un solo lugar tiene una razón práctica y otra de seguridad.

En la práctica, evita que cada servicio mantenga su propia lista de usuarios y contraseñas. Si cada servicio tuviera la suya, habría que crear, modificar y eliminar cada cuenta en varios sitios a la vez, y mantenerlas sincronizadas se volvería casi imposible: un usuario que cambia su contraseña en el correo pero no en los archivos, un ex empleado que queda activo en un servicio olvidado. Con un único directorio, la cuenta se crea una sola vez y todos los servicios la reconocen.

En seguridad, permite aplicar una única política de contraseñas y de acceso desde un solo punto, en lugar de dispersarla por cada servicio: una sola regla de expiración, una sola puerta de entrada que vigilar y un solo lugar donde revocar el acceso de quien deja la organización.

**De qué dependen los demás servicios**

Del directorio dependen casi todos los demás:

*  Los escritorios, para saber quién inicia sesión.
*  El correo, para autenticar a quien consulta su buzón.
*  Los archivos compartidos, para decidir quién accede a qué.
*  La web y las aplicaciones, para reconocer a sus usuarios.

Por eso es el primero que conviene definir en la estructura. El capítulo Diseño de Seguridad[^cap-16] propone precisamente que la autenticación y la autorización se otorguen exclusivamente desde el controlador de dominio, sin usuarios locales en cada escritorio. Las alternativas para construirlo se evalúan con el método del capítulo El Método de Evaluación[^cap-11], como se describe en Evaluar los Servicios de Infraestructura[^cap-13].

## Servicios de Infraestructura y Servicios de Aplicación

Conviene separar los servicios en dos grupos, porque cada uno ocupa un lugar distinto en la migración.

**Los servicios de infraestructura**

Son los que sostienen la red misma y a los demás servicios. Sin ellos nada más funciona:

*  **Resolución de nombres (DNS)**: traduce los nombres de los equipos en direcciones de red.
*  **Asignación de direcciones (DHCP)**: entrega una dirección a cada equipo que se conecta.
*  **Directorio y autenticación**: guarda las cuentas y decide quién es cada usuario.
*  **Archivos compartidos**: guarda y comparte los documentos de forma centralizada.
*  **Impresión en red**: centraliza las impresoras y las comparte con los escritorios.

**Los servicios de aplicación**

Son los que prestan funciones directamente a los usuarios y se apoyan sobre los de infraestructura:

*  **Correo electrónico**.
*  **Web**.
*  **Bases de datos**.
*  **Mensajería instantánea**.
*  **Videoconferencia**.

**Las dependencias fijan el orden**

Esta separación refleja las dependencias entre servicios: el correo necesita del DNS para resolver los nombres, del directorio para autenticar y de los archivos para guardar los buzones; la web necesita del directorio y de las bases de datos. Por eso orienta el orden de la migración: primero se migra lo que sostiene, luego lo que se apoya. Migrar un servicio de aplicación antes que su infraestructura equivaldría a ponerle techo a una casa que todavía no tiene cimientos.

## Alta Disponibilidad y Respaldo

Los servicios que sostienen la operación de la organización deben estar pensados para no caerse. Dos prácticas lo garantizan.

**Alta disponibilidad**

La alta disponibilidad evita que el servicio quede fuera de servicio cuando falla un componente. Se logra con dos mecanismos:

*  **Redundancia**: más de un equipo prestando el mismo servicio, de modo que si uno falla el otro sigue.
*  **Conmutación (*failover*)**: el mecanismo que pasa el trabajo al equipo que sigue en pie cuando otro falla, sin que el usuario lo note.

El objetivo no es que un servicio nunca falle —todo falla tarde o temprano—, sino que la falla no se note.

**Respaldo**

El respaldo copia los datos y las configuraciones para poder recuperarlos ante una falla, un error humano o un incidente. Un servicio sin respaldo es un servicio que no se puede recuperar.

Una regla práctica muy difundida es la "3-2-1": mantener **tres copias**, en al menos **dos medios** distintos, y con **una** de ellas fuera del sitio. Así, ni la pérdida de un disco ni la de una sede dejan a la organización sin sus datos.

**RPO y RTO**

Para dimensionar el respaldo conviene definir dos parámetros:

*  **RPO** (*Recovery Point Objective*, "objetivo de punto de recuperación"): cuánto dato se está dispuesto a perder, medido en el tiempo transcurrido desde el último respaldo.
*  **RTO** (*Recovery Time Objective*, "objetivo de tiempo de recuperación"): cuánto tiempo se está dispuesto a esperar para volver a tener el servicio en pie.

Cuanto menores sean ambos, mayor será el costo del respaldo, de modo que conviene fijarlos según la criticidad de cada servicio: un servicio medular puede exigir un RPO de minutos y un RTO de horas, mientras que uno auxiliar tolera valores más holgados.

La operación continua de estos servicios —monitoreo, respaldo, actualizaciones y endurecimiento— se desarrolla en el capítulo Operación y Seguridad de los Servicios[^cap-22].


______________

[^cap-16]: ver el capítulo 16 — Diseño de Seguridad
[^cap-11]: ver el capítulo 11 — El Método de Evaluación
[^cap-13]: ver el capítulo 13 — Evaluar los Servicios de Infraestructura
[^cap-22]: ver el capítulo 22 — Operación y Seguridad de los Servicios

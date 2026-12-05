# Diseño de la Arquitectura y Plan de Ejecución

Habiendo levantado la información del hardware, del software, de los servicios y de los formatos y protocolos, y habiendo evaluado y elegido las alternativas libres, es momento de cerrar el plan: dibujar el mapa completo de la migración y trazar la ruta que se seguirá. Esta etapa convierte las decisiones en un diseño y en un plan: define qué se migra, en qué se convierte cada componente y en qué orden se ejecutan los cambios. Este plan es lo que se pondrá en marcha en la parte siguiente[^parte-4], al ejecutar la migración.

## Diseño de Arquitectura

El diseño de arquitectura es el mapa que describe, antes de migrar, cómo quedará la plataforma tecnológica: qué componentes la conforman, cómo se relacionan entre sí y con qué alternativa libre se sustituye cada pieza privativa. Aquí se dibuja el destino; el plan de ejecución trazará después el camino para llegar a él.

**El mapa de la arquitectura**

Dibuja el mapa completo antes de migrar. Habiendo estudiado la topología de los servicios, de los escritorios y de las herramientas necesarias, ubica en él cada componente que implementarás en la migración y reconoce a los sujetos a migrar (sistemas operativos, herramientas y servicios) junto con las relaciones que los vinculan al resto de la plataforma tecnológica.

Un mapa útil muestra, al menos:

*  Los equipos y sus roles: servidores, estaciones de trabajo y dispositivos de red.
*  Los servicios y de qué dependen unos de otros.
*  Los flujos de datos: dónde se guardan y quién los consume.
*  Los puntos donde la plataforma se conecta con el exterior: acceso a Internet, sedes remotas, proveedores.

No hace falta una herramienta especial: basta un diagrama claro y mantenido. Lo importante es que cualquier persona del equipo pueda ver de un vistazo qué hay y cómo se relaciona.

**Los componentes a migrar y sus sustitutos**

Para cada componente privativo, el diseño debe responder una misma pregunta: **con qué alternativa libre se sustituye**. La respuesta sale de la clasificación del software y de los servicios levantados en la parte anterior[^parte-2] y de las evaluaciones de esta parte.

Conviene registrar, para cada componente:

*  El componente privativo y la función que cumple.
*  La alternativa libre elegida para sustituirlo.
*  Si la sustitución es directa (compatible), requiere conversión (migrable) o no tiene alternativa (incompatible).
*  Cómo se resuelve el caso incompatible: con WINE o con aplicaciones remotas (ver Aplicaciones Remotas[^cap-21]).

**Las dependencias**

Ningún componente se migra en el vacío: cada uno depende de otros. Antes de poder avanzar con un elemento deben estar resueltas sus dependencias de:

*  **Autenticación**: el directorio (controlador de dominio) debe existir antes que los escritorios y servicios que le preguntan quién es cada usuario.
*  **Almacenamiento**: los archivos compartidos y el respaldo deben estar listos antes de mover los datos.
*  **Red**: la resolución de nombres (DNS) y la asignación de direcciones (DHCP) sostienen a todo lo demás.

El capítulo La Estructura de los Servicios[^cap-15] describe este orden: primero se migra lo que sostiene, luego lo que se apoya.

**La convivencia con lo no migrado**

En casi toda migración habrá componentes que no se migran, al menos por un tiempo. El diseño debe decir, para cada uno, cómo convivirá con lo ya migrado: si se accede por aplicaciones remotas, si se mantiene aislado en un segmento de red o si comparte servicios con los sistemas nuevos. Dejar esto sin definir es una de las causas más comunes de retrasos y de fricciones con los usuarios.

**El diseño de seguridad**

El diseño de seguridad descrito en el capítulo Diseño de Seguridad[^cap-16] forma parte de esta arquitectura y debe quedar definido antes de construir los escritorios: la autenticación exclusiva desde el dominio, la restricción de privilegios y el endurecimiento de los equipos no se añaden después, se dibujan como parte del mapa.

**Alta disponibilidad y balanceo de carga**

Los servicios que sostienen la operación no deben caerse. El diseño debe indicar, para cada uno, cómo se garantiza su continuidad:

*  **Alta disponibilidad**: que el servicio se replique y tolere la falla de un nodo. El directorio, por ejemplo, puede replicarse en modo multi-master (cualquier réplica atiende peticiones y mantiene la base sincronizada); la orquestación y la impresión pueden apoyarse en la alta disponibilidad del hypervisor.
*  **Balanceo de carga**: que las peticiones se repartan entre varios nodos, ya sea por concurrencia o por ubicación geográfica. Una forma sencilla es hacerlo por DNS, con entradas SRV que alternan entre las direcciones de los nodos y permiten dar pesos o prioridades.

**Red y direccionamiento**

El diseño de red debe dejar previsto cómo se identifican y se ubican los equipos migrados:

*  **Segmentación**: un esquema de direccionamiento en el que se pueda leer, a partir de la dirección IP, en qué localidad, piso o departamento está cada equipo (e incluso a qué usuario se le asignó). Esto facilita el diagnóstico y la administración.
*  **Dominio y nombres**: usar un dominio de red distinto al vigente durante las pruebas (por ejemplo, uno con sufijo de laboratorio), y asignar a cada estación migrada un nombre de equipo relacionado con su usuario, de modo que sea único y predecible.
*  **Conectividad de los clientes**: cada cliente debe apuntar al controlador de dominio como su servidor de nombres y resolver su propio nombre completo (FQDN) para poder autenticarse contra el servicio.

**Hardware y virtualización**

El diseño define el hardware que alojará los servicios. Como regla, cada servicio corre en dos máquinas virtuales (o servidores) para tolerancia a fallas, dimensionadas según su carga:

*  Para las pruebas de laboratorio basta un dimensionamiento modesto: unos pocos núcleos, algunos GB de memoria y almacenamiento suficiente.
*  Para producción, se dimensiona según la cantidad de usuarios: el directorio atiende decenas de miles de usuarios con pocos GB de memoria; la orquestación escala según la cantidad de escritorios administrados.
*  El almacenamiento se separa en volúmenes (sistema, máquinas virtuales, respaldos, registros) y, cuando aplica, se apoya en una red de almacenamiento (SAN).

## Plan de Ejecución

El plan de ejecución traza la ruta: define el orden de los pasos, gestiona las dependencias y prevé la convivencia con lo no migrado. Es el documento que guía el trabajo de la parte siguiente.

**El orden de los pasos**

Necesitarás trazar la ruta que define el orden de los pasos en la migración. El nivel de complejidad de los servicios existentes obligará a tener cubiertas algunas dependencias antes de poder avanzar, como la integración con los sistemas de autenticación y autorización de recursos en red. Un orden recomendable es:

1.  Migrar primero la infraestructura: DNS, DHCP, directorio, archivos e impresión.
2.  Migrar luego los servicios de aplicación: correo, web, bases de datos y mensajería.
3.  Migrar después los escritorios, comenzando por una estación piloto.
4.  Resolver al final los casos incompatibles, cuando el resto ya esté migrado.

**Qué, cuándo, cómo, dónde y en cuántas etapas**

En el plan se define, para cada actividad:

*  **Qué** se hace: el componente que se migra o el cambio que se aplica.
*  **Cuándo**: antes, durante o después de qué otra actividad.
*  **Cómo**: con qué manuales y recetas.
*  **Dónde**: en cuáles equipos, servicios o clientes.
*  **En cuántas etapas**: cómo se divide el trabajo para avanzar sin interrumpir la operación.

**Los tres ambientes**

Ningún cambio llega a producción directamente: pasa primero por el ambiente experimental (desarrollo) y luego por el de certificación, como se describe en el capítulo Pruebas de Migración[^cap-18]. El plan debe indicar, para cada cambio, en qué ambiente se prueba y cuándo se promueve al siguiente.

**La convivencia durante la ejecución**

En muchos casos habrá convivencia con sistemas que no serán migrados, al menos no durante los procesos planificados. El plan debe incluir los pasos a seguir en esos casos: qué se mantiene en paralelo, durante cuánto tiempo y cuándo se retira. Para los servicios, esta convivencia se describe en el capítulo Migración de Servicios[^cap-19].

**La reversa**

Todo paso del plan debe tener previsto cómo volver atrás si algo sale mal. Para los servicios es el período de convivencia: el nuevo corre junto al anterior hasta comprobar que funciona. Para los escritorios es la reversa (*rollback*), descrita en el capítulo Migración de Escritorios: estación piloto y escalamiento[^cap-20]. Un plan sin reversa es un plan que no se puede corregir.

**El plan como documento vivo**

El plan no se escribe una sola vez: se revisa y ajusta a medida que la migración avanza y se conocen mejor los sistemas. Documentarlo todo desde el inicio (ver Documentación del Proceso[^cap-23]) permite actualizarlo con lo aprendido en cada etapa y sostener el mantenimiento futuro.


______________

[^parte-4]: ver la Parte 4 — Ejecutar el Plan
[^parte-2]: ver la Parte 2 — Preparar el Plan
[^cap-21]: ver el capítulo 21 — Aplicaciones Remotas
[^cap-15]: ver el capítulo 15 — La Estructura de los Servicios
[^cap-16]: ver el capítulo 16 — Diseño de Seguridad
[^cap-18]: ver el capítulo 18 — Pruebas de Migración
[^cap-19]: ver el capítulo 19 — Migración de Servicios
[^cap-20]: ver el capítulo 20 — Migración de Escritorios: estación piloto y escalamiento
[^cap-23]: ver el capítulo 23 — Documentación del Proceso

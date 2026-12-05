# Plan para tener un plan

Migrar a Software Libre requiere tiempo y esfuerzo, sobre todo en organizaciones con sistemas complejos que resguardan datos sensibles y donde es posible que existan procesos que se realizan usando piezas de software antiguas, desatendidas (sin soporte) o poco documentadas y donde algunas configuraciones "cableadas" (definidas estáticamente) pueden complicar algunos cambios.

Cualquiera sea el caso, es posible optimizar mucho los esfuerzos si se tiene un plan con etapas y objetivos definidos y sólo será posible una buena migración si se realiza ordenadamente. A grandes rasgos, este libro plantea que el plan de migración se arma considerando las siguientes etapas, cada una de las cuales se desarrolla en su capítulo correspondiente.

## Creación de un Laboratorio de Pruebas

Antes de cualquier actividad de migración, se recomienda disponer un área destinada al trabajo de migración, con las condiciones mínimas necesarias para llevar a cabo las distintas tareas de estudio, prueba y documentación, identificado como "Laboratorio de Migración" (o algún nombre similar).

Además de facilitar y motivar al equipo de trabajo, pues eso ayuda a sentir pertenencia, un espacio definido explícitamente para realizar las múltiples actividades optimiza la fuerza de trabajo y la concentración de esfuerzos, la disponibilidad de herramientas y equipos donde se puedan realizar pruebas y estudiar resultados fuera del ambiente de producción.

Esta etapa se desarrolla en el capítulo El Laboratorio de Pruebas[^cap-6].

## Levantamiento de Información

La primera y fundamental actividad a realizar en el Laboratorio de Migración, es conocer con la mayor cantidad de detalle posible la arquitectura, la topología y las relaciones (muchas veces muy entreveradas) de los sistemas que actualmente opera en las estaciones de trabajo.

También será necesario contar con información detallada del hardware sobre el cual corren los sistemas y estudiar documentación que especifique su funcionamiento en GNU/Linux.

Además, conviene identificar los formatos de archivo y los protocolos que usan los sistemas y los servicios, pues de su documentación dependerá la interoperabilidad al migrar.

Finalmente, pero no menos importante, se aconseja conocer con qué talento humano se cuenta para emprender el proceso de migración, conociendo las habilidades existentes para poder integrarlas de forma coherente en el proceso.

Esta etapa se desarrolla en los capítulos El Hardware: Levantamiento y Clasificación[^cap-7], El Software: Levantamiento y Clasificación[^cap-8], Los Servicios: Levantamiento y Clasificación[^cap-9] y Formatos y Protocolos[^cap-10].

## Evaluación de Alternativas

Los componentes de Software Privativo a migrar (sistemas operativos, servicios y herramientas) tendrán con toda seguridad varias alternativas libres con las cuales podrán sustituirse, y no es trivial escoger entre ellas: la que "gusta más" no siempre es la más apropiada para integrarse con los sistemas existentes ni la que convendrá mantener funcionando por varios años.

Para evitar la arbitrariedad, este libro propone un método de evaluación —opciones a evaluar, criterios en dos niveles (categorías y funciones con pesos), puntuación en escala de 1 a 7, ponderación y selección por umbrales— que se describe en detalle en el capítulo El Método de Evaluación[^cap-11]. Ese método se aplica, en los capítulos siguientes[^caps-12-14], para escoger el sistema operativo y el escritorio (Evaluar el Sistema Operativo y el Escritorio[^cap-12]) y los servicios (Evaluar los Servicios de Infraestructura[^cap-13] y Evaluar los Servicios de Aplicación[^cap-14]).

## Diseño de Arquitectura

Define y, de ser posible, dibuja el mapa completo antes de migrar: las rutas, sus pasos y el mayor detalle de cada componente, ubicando cada elemento que implementarás en la migración y reconociendo los sujetos a migrar (sistemas operativos, herramientas, servicios) y las relaciones que los vinculan con el resto de la plataforma tecnológica.

Este diseño abarca también la estructura de los servicios (La Estructura de los Servicios[^cap-15]) y el diseño de seguridad (Diseño de Seguridad[^cap-16]), que quedan definidos antes de construir los escritorios.

## Plan de Ejecución

Necesitarás trazar la ruta que define el orden de los pasos en la migración, gestionando las dependencias y la convivencia con sistemas que no serán migrados. En este plan se define qué se hace, cuándo, cómo y dónde, y en cuántas etapas.

El diseño de la arquitectura y el plan de ejecución se desarrollan juntos en el capítulo Diseño de la Arquitectura y Plan de Ejecución[^cap-17].

## Pruebas de Migración

Prueba bien de implantar. Haz esto para todos y cada uno de los elementos o cambios que incluyas durante todas las etapas de migración. Evita actualizar sin probar suficientemente en un ambiente espejo del productivo y nunca uses ningún software sin verificar su funcionamiento y comportamiento.

Encontrarás posteriormente consejos para separar en distintos estados cada tecnología a implementar o cada cambio a realizar, en resumen, una etapa experimental (desarrollo) donde toda prueba o cambio es posible para evaluarse, una de observación y ajustes (certificación) donde las decisiones y recetas acordadas se estabilizan y aseguran y una de producción donde los únicos cambios posibles deben haber pasado estrictamente por las dos etapas anteriores.

Esto asegurará la continuidad operativa y dará mayores certezas sobre qué componentes y configuraciones son idóneas, seguras y estables para su continuidad operativa.

Esta etapa se desarrolla en el capítulo Pruebas de Migración[^cap-18].

## Implementación en Producción

Escala progresivamente. Cuando implementes un nuevo sistema o componente, observa su funcionamiento en un número inicialmente reducido de casos. Migra siempre un conjunto reducido y manejable de estaciones de trabajo o usuarios del sistema que te garanticen estabilidad suficiente para ir ampliando el radio de acción.

Migra primero lo más fácil. El proceso de migración debe comenzar por la migración de sistemas que tengan un bajo impacto operativo en el funcionamiento total de la organización. En muchos casos un buen número de las computadoras de una red realizan actividades en programas comunes que migrados a Software Libre no representarán mayor diferencia de rendimiento y funcionalidad en sus labores cotidianas ni de la continuidad operativa de la organización.

La puesta en producción de los servicios se desarrolla en el capítulo Migración de Servicios[^cap-19] y la de los escritorios en Migración de Escritorios: estación piloto y escalamiento[^cap-20]. El software incompatible que no se pueda sustituir se resuelve con Aplicaciones Remotas[^cap-21], y los servicios ya migrados se operan y protegen según Operación y Seguridad de los Servicios[^cap-22].

## Documentación

Documenta todo: de este factor dependerá en gran medida la optimización de los esfuerzos en la migración. En un sistema (una wiki es uno de ellos) se deben ir recopilando todas las informaciones pertinentes a los procesos, logros, resolución de problemas y datos que sean de relevancia para la generación de la documentación final del proceso. Si esto se cumple, es decir, si se documentan todos los procesos y las actividades realizadas, se tendrá un espacio donde se puedan consultar las configuraciones, topologías, soluciones y demás datos importantes para el futuro mantenimiento o escalabilidad de los sistemas de información de la organización migrada.

Esta etapa se desarrolla en el capítulo Documentación del Proceso[^cap-23].


______________

[^cap-6]: ver el capítulo 6 — El Laboratorio de Pruebas
[^cap-7]: ver el capítulo 7 — El Hardware: Levantamiento y Clasificación
[^cap-8]: ver el capítulo 8 — El Software: Levantamiento y Clasificación
[^cap-9]: ver el capítulo 9 — Los Servicios: Levantamiento y Clasificación
[^cap-10]: ver el capítulo 10 — Formatos y Protocolos
[^cap-11]: ver el capítulo 11 — El Método de Evaluación
[^caps-12-14]: ver los capítulos 12, 13 y 14
[^cap-12]: ver el capítulo 12 — Evaluar el Sistema Operativo y el Escritorio
[^cap-13]: ver el capítulo 13 — Evaluar los Servicios de Infraestructura
[^cap-14]: ver el capítulo 14 — Evaluar los Servicios de Aplicación
[^cap-15]: ver el capítulo 15 — La Estructura de los Servicios
[^cap-16]: ver el capítulo 16 — Diseño de Seguridad
[^cap-17]: ver el capítulo 17 — Diseño de la Arquitectura y Plan de Ejecución
[^cap-18]: ver el capítulo 18 — Pruebas de Migración
[^cap-19]: ver el capítulo 19 — Migración de Servicios
[^cap-20]: ver el capítulo 20 — Migración de Escritorios: estación piloto y escalamiento
[^cap-21]: ver el capítulo 21 — Aplicaciones Remotas
[^cap-22]: ver el capítulo 22 — Operación y Seguridad de los Servicios
[^cap-23]: ver el capítulo 23 — Documentación del Proceso

# Migración de Servicios

La migración de los servicios sigue el orden definido en La Estructura de los Servicios[^cap-15]: primero se migra lo que sostiene (la infraestructura) y luego lo que se apoya (la aplicación). En cada servicio se repite una misma secuencia, de modo que el procedimiento es el mismo para un directorio, un correo o una base de datos: preparar, migrar los datos, convivir, cortar y retirar.

## Preparar la migración

Antes de tocar el servicio en producción conviene tener resuelto:

*  **Con qué alternativa libre se sustituye**: la decisión tomada en la evaluación, descrita en los capítulos Evaluar los Servicios de Infraestructura[^cap-13] y Evaluar los Servicios de Aplicación[^cap-14].
*  **Qué datos se van a mover** y de qué manera: si el formato se procesa directamente o requiere conversión.
*  **Que el servicio ya fue probado** en el laboratorio, según el capítulo Pruebas de Migración[^cap-18]. Ningún servicio llega a producción sin haber pasado por el ambiente experimental y el de certificación.

**Dimensionar la capacidad**

Conviene además comprobar que el hardware asignado alcanza para la carga prevista, usando como referencia la documentación del producto. Algunos valores orientativos:

*  El directorio (por ejemplo, FreeIPA) atiende del orden de 10 000 usuarios y 100 grupos con unos pocos GB de memoria, y decenas de miles con más memoria.
*  La orquestación (por ejemplo, Puppet) administra miles de escritorios con un servidor de varios núcleos, decenas de GB de memoria y cientos de GB de disco.
*  La cola de impresión consume pocos recursos, porque el procesamiento de los documentos se hace en los clientes y el servicio sólo los reenvía a los controladores.

Conviene verificar estos valores en la etapa de parametrización, ajustando la capacidad a la demanda real de la organización.

## Migrar los Datos

Cada servicio guarda información que debe preservarse: los buzones del correo, las cuentas del directorio, los archivos compartidos, las bases de datos. Migrar un servicio es, ante todo, migrar sus datos sin perderlos: a veces el formato se procesa directamente y otras veces hay que pasarlo por un formato intermedio, como se indicó en El Software[^cap-8] y en Formatos y Protocolos[^cap-10].

Antes de dar por buena la migración conviene verificar que nada se perdió ni se alteró en el camino: comparar cantidades, comprobar la integridad de los archivos y, en lo posible, abrir o consultar una muestra de los datos migrados. Un dato que se pierde en esta etapa ya no se recupera después.

## El Período de Convivencia

Cuando el servicio nuevo está listo, se deja correr junto al anterior durante un tiempo: el nuevo recibe una parte del tráfico o un conjunto reducido de usuarios, y se observa su comportamiento.

En este período conviene vigilar, al menos:

*  Que el servicio nuevo responde correctamente a quienes lo usan.
*  Que no se producen errores ni caídas.
*  Que los datos se mantienen sincronizados con el servicio anterior, si ambos conviven escribiendo.

La convivencia es también la red de seguridad: mientras el servicio anterior siga en pie, siempre es posible volver atrás. Sólo cuando se comprueba que el nuevo funciona como se espera se avanza al corte.

## El Corte y el Retiro

El corte entrega el servicio nuevo a todos los usuarios y deja de usarse el anterior. Conviene hacerlo en un momento de baja actividad y avisar a los usuarios de antemano, para reducir el impacto de cualquier imprevisto.

Luego se retira el sistema viejo, asegurándose de que no queden datos ni funciones que dependan de él. Si durante el corte algo falla, se vuelve al servicio anterior —la reversa—, que todavía está en pie; por eso el retiro se hace después, cuando el corte ya está estabilizado.

## Servicios que no se migran

Algunos servicios no tendrán alternativa libre y deberán convivir más tiempo o de manera permanente. En esos casos se aplica lo descrito en Aplicaciones Remotas[^cap-21] y en el plan de ejecución, que prevé la convivencia con sistemas no migrados.

Para cada uno de estos servicios conviene dejar documentado por qué no se migra, cómo se accede mientras tanto y cuándo se revisará la decisión, de modo que no quede como una excepción silenciosa.

Migrado el servicio, comienza su vida en producción: el monitoreo, el respaldo y el endurecimiento se describen en el capítulo Operación y Seguridad de los Servicios[^cap-22], y todo el proceso queda registrado según Documentación del Proceso[^cap-23].


______________

[^cap-15]: ver el capítulo 15 — La Estructura de los Servicios
[^cap-13]: ver el capítulo 13 — Evaluar los Servicios de Infraestructura
[^cap-14]: ver el capítulo 14 — Evaluar los Servicios de Aplicación
[^cap-18]: ver el capítulo 18 — Pruebas de Migración
[^cap-8]: ver el capítulo 8 — El Software: Levantamiento y Clasificación
[^cap-10]: ver el capítulo 10 — Formatos y Protocolos
[^cap-21]: ver el capítulo 21 — Aplicaciones Remotas
[^cap-22]: ver el capítulo 22 — Operación y Seguridad de los Servicios
[^cap-23]: ver el capítulo 23 — Documentación del Proceso

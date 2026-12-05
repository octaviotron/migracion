# Pruebas de Migración

Prueba bien antes de implantar. Haz esto con todos y cada uno de los elementos o cambios que incluyas en la migración: evita actualizar sin probar suficientemente en un ambiente espejo del productivo y nunca uses ningún software sin verificar su funcionamiento y comportamiento.

Probar no es un trámite ni un paso opcional: es lo que separa una migración controlada de una que pone en riesgo la continuidad operativa. Cada programa, cada configuración y cada receta debe demostrar que funciona antes de llegar a manos de los usuarios.

## Los tres ambientes

Para probar sin afectar la operación de la organización, los cambios se separan en tres ambientes (estados), por los que todo cambio transita en orden:

*  **Ambiente Experimental (desarrollo)**: aquí toda prueba o cambio es posible. Se instalan alternativas nuevas, se realizan actualizaciones o cambios de versión y todo cambio de configuración se aplica aquí por primera vez, para observar su comportamiento y descartar fallas. Es el único lugar donde se puede experimentar libremente.
*  **Ambiente de Certificación (Q&A o estabilización)**: donde las decisiones y recetas acordadas se estabilizan y aseguran. Es una copia del ambiente de producción, para probar en condiciones similares sin afectarlo. Aquí se valida que la receta funciona en condiciones equivalentes a las reales.
*  **Ambiente de Producción**: donde los únicos cambios posibles son los que han pasado estrictamente por los dos ambientes anteriores.

El flujo es siempre el mismo: un cambio nace en el experimental, se estabiliza en el de certificación y sólo entonces se promueve a producción. Nunca se salta un ambiente, por pequeña que parezca la modificación.

## Qué se prueba

En el ambiente experimental se verifica, al menos: que el programa se instale sin problemas de dependencias, que corra y se pueda operar, que lo haga con estabilidad y que no manifieste ningún comportamiento inesperado o no deseado.

Según el tipo de componente, conviene probar funciones concretas:

*  **Controlador de dominio**: autenticación de usuarios, uso de protocolos cifrados y contraseñas seguras, provisión de credenciales para acceder a recursos, acceso vía LDAP y funcionamiento de la interfaz gráfica de administración.
*  **Orquestación**: instalación remota de aplicaciones, actualización y reemplazo de programas y configuraciones, soporte técnico remoto e interfaz gráfica de administración.
*  **Cola de impresión**: instalación de las impresoras y de sus controladores, impresión en distintos tamaños y bandejas, texto e imágenes, doble cara y color (si el dispositivo lo permite), impresión vía IPP y publicación de la impresora en la red.
*  **Escritorio**: instalación del sistema y sus adaptaciones, autenticación del usuario contra el dominio, acceso a sus archivos y servicios, y las tareas cotidianas (abrir, editar, imprimir, compartir).

En la certificación se verifica además que las recetas acordadas funcionan en condiciones equivalentes a las reales, con datos y usuarios similares a los de producción.

## Tipos de prueba

Más allá del componente concreto, conviene cubrir distintos tipos de prueba:

*  **Funcional**: que el componente hace lo que se espera, con las funciones y opciones que se describieron en su evaluación.
*  **De integración**: que el componente se comunica correctamente con el resto —el directorio, la red, los archivos, el respaldo—. Un programa puede funcionar bien aislado y fallar al integrarse.
*  **De regresión**: que un cambio nuevo no rompe lo que ya funcionaba. Cada modificación debe volver a probar, al menos en lo esencial, lo que toca.
*  **De rendimiento**: que responde con la carga prevista (usuarios, peticiones, volumen de datos), según el dimensionamiento del capítulo Migración de Servicios[^cap-19].
*  **De seguridad**: que no abre puertos ni privilegios de más, y que cumple el diseño de seguridad del capítulo Diseño de Seguridad[^cap-16].
*  **De usabilidad**: que el usuario final puede operarlo sin ayuda. Aquí es donde la estación piloto del capítulo Migración de Escritorios: estación piloto y escalamiento[^cap-20] aporta la mirada del usuario real.

## Registrar y documentar las pruebas

Cada prueba debe quedar registrada: qué se probó, cómo se probó y cuál fue el resultado. Sin ese registro no hay forma de saber qué quedó pendiente ni de repetir la prueba en el futuro.

Conviene anotar, por cada prueba:

*  El componente o cambio probado y su versión.
*  El ambiente en el que se probó.
*  Los pasos seguidos y los resultados obtenidos.
*  Los problemas encontrados y cómo se resolvieron.

Este registro alimenta la documentación del proceso, descrita en el capítulo Documentación del Proceso[^cap-23], y es la base para decidir si un cambio puede avanzar al ambiente siguiente.

## Certificar antes de producir

Un cambio pasa a producción sólo cuando ha sido probado y certificado: esto significa que existe evidencia de que funciona, de que no rompe lo existente y de que fue probado en condiciones equivalentes a las reales.

Para certificar conviene definir de antemano el criterio de aceptación: qué tiene que cumplir el cambio para darse por bueno. Un criterio claro evita decidir por impresiones y permite que cualquier miembro del equipo sepa si un cambio está listo o no.

Esto asegura la continuidad operativa y da mayores certezas sobre qué componentes y configuraciones son idóneas, seguras y estables para su continuidad operativa.


______________

[^cap-19]: ver el capítulo 19 — Migración de Servicios
[^cap-16]: ver el capítulo 16 — Diseño de Seguridad
[^cap-20]: ver el capítulo 20 — Migración de Escritorios: estación piloto y escalamiento
[^cap-23]: ver el capítulo 23 — Documentación del Proceso

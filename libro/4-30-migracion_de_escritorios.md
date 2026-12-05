# Migración de Escritorios: estación piloto y escalamiento

Para un usuario final la migración deja de ser un concepto abstracto y comienza a ser un hecho tangible después de todos los procesos anteriores. Es recomendable que todo el sistema y cada nuevo componente que se le suministre posteriormente haya pasado obligatoriamente por las pruebas descritas en el capítulo Pruebas de Migración[^cap-18] y se haya certificado su estabilidad, para reducir al mínimo las incidencias y poder corregir cualquier falla o mejora antes de presentarse en producción.

Los servicios ya migrados —el directorio, los archivos, el correo— están en pie antes de que el primer escritorio cambie. La migración de escritorios no parte de cero: se apoya en la infraestructura descrita en La Estructura de los Servicios[^cap-15].

## El Instalador

El proceso de instalación del Sistema Operativo junto a las modificaciones necesarias normalmente se realiza de dos maneras:

1) Se hace una instalación del sistema base y se corre un script que realice las adaptaciones. Es la vía más rápida cuando los cambios son pocos y sencillos.

2) Se construye un instalador a la medida (a veces llamado "semilla") que incluya e implemente estas variaciones. Hay varias maneras de hacer esto, ya sea modificando Debian Installer[^debian-installer] o haciendo copias instalables de una estación modelo. Es la vía recomendada cuando la organización es grande y todos los escritorios deben quedar idénticos.

La semilla suele incorporar, además del sistema base, los ajustes que todo escritorio comparte:

*  **La autenticación contra el dominio**: el módulo que crea el directorio personal del usuario al iniciar sesión y fija los permisos por defecto (umask).
*  **El respaldo del sistema**: una herramienta que captura el estado del sistema en puntos de recuperación periódicos.
*  **El bloqueo de actualizaciones automáticas** y de repositorios no controlados, para que el escritorio no cambie de versión sin autorización.
*  **La integración con los servicios**: sincronización de hora (necesaria para los certificados), resolución del nombre del equipo y acceso al controlador de dominio.
*  **La apariencia**: tema visual, fondo, atajos de teclado y la lista de aplicaciones del menú, para que el escritorio se parezca a lo que los usuarios conocen.

Para construir una distribución a la medida desde cero, con Debian como base, el anexo Distribuciones GNU/Linux a la medida[^receta-distro] describen los apectos generales del procedimiento.

## La Receta de Migración

La migración de un escritorio se resume en una secuencia de pasos, probada y certificada previamente en el laboratorio:

*  **Desplegar el escritorio**: instalar el sistema y sus adaptaciones usando la semilla descrita anteriormente, de modo que todos los escritorios queden configurados de manera idéntica.
*  **Migrar los datos del usuario**: traspasar los documentos, el perfil y las configuraciones del usuario al nuevo escritorio.
*  **Configurar**: aplicar el diseño de seguridad (controlador de dominio, ausencia de usuarios locales, permisos y restricciones de ejecución) y verificar que el usuario puede autenticarse, cambiar su contraseña contra el dominio y acceder a sus archivos y servicios.
*  **Cortar (cutover)**: poner el nuevo escritorio en manos del usuario en su jornada real, retirando o dejando disponible el anterior según lo previsto.
*  **Reversa (rollback)**: tener previsto cómo volver al estado anterior si el corte falla, para no interrumpir la operación.

**La migración de los datos del usuario**

Es el paso que más incidencias produce y conviene hacerlo con cuidado. Se trata de decidir, para cada cosa que el usuario tenía:

*  **Qué se copia**: los documentos y archivos de trabajo, que deben llegar tal cual al nuevo escritorio.
*  **Qué se convierte**: los archivos en formatos privativos que conviene pasar a un formato libre, como se indicó en Formatos y Protocolos[^cap-10].
*  **Qué se deja atrás**: los programas y configuraciones que no tienen sentido en el nuevo sistema, como los propios del software privativo sustituido.

Conviene preparar esta migración con el usuario: preguntarle dónde guarda su trabajo y qué considera imprescindible, para no perder nada que le importe y no arrastrar lo que ya no usa.

## Estación Piloto

Realiza la migración de uno o unos pocos escritorios, de preferencia aquellos cuyas herramientas de software impacten lo menos posible los procesos diarios. La estación piloto es una prueba a escala real: valida la receta con usuarios de verdad antes de extenderla a todos.

Para escoger el piloto conviene combinar tres perfiles de usuario:

*  **Un voluntario motivado**: alguien con ganas de aprender a usar Software Libre, que reporte las incidencias sin desanimarse.
*  **Un crítico o escéptico**: quien manifieste rechazo o reservas sobre la migración. Será exigente y minucioso, y sus observaciones revelan los detalles que a otros se les escapan.
*  **Un usuario con conocimientos medios de GNU/Linux** que no pertenezca al equipo de migración: aporta reportes con criterio técnico y comentarios útiles.

Los integrantes del equipo de migración podrán no advertir detalles que un usuario encontrará rápidamente, ya sea al usar herramientas y funciones que sólo se prueban en la práctica de las actividades diarias, o porque el nivel técnico busca por vías distintas alguna función como desmontar un pendrive o copiar y mover un archivo. La mirada del usuario real —y su resistencia al cambio, tratada en Resistencia al Cambio y Motivación[^cap-4]— es parte de lo que la estación piloto pone a prueba.

## Escalamiento

A medida que las incidencias sean resueltas y ningún problema importante quede pendiente, se podrán ir migrando más escritorios. Conviene escalar en tandas, ampliando el radio poco a poco y verificando en cada tanda que la receta sigue funcionando.

El análisis del reporte de incidencias y la documentación de técnicas y soluciones es fundamental para avanzar progresivamente de manera segura, estable y controlada. Ese registro alimenta la documentación del capítulo Documentación del Proceso[^cap-23] y sirve para no repetir los mismos errores en las tandas siguientes.

## Acompañamiento al usuario

La migración no termina cuando el usuario recibe su escritorio nuevo: termina cuando lo usa con soltura. En los primeros días conviene:

*  Estar cerca para resolver las dudas y los tropiezos del arranque.
*  Recoger las incidencias y canalizarlas por el sistema de tickets.
*  Reforzar lo que el usuario ya sabía hacer y mostrarle lo que ganó con el cambio.

Este acompañamiento retoma las recomendaciones del capítulo Tips[^tips] —involucrar, sensibilizar y no confrontar— y es lo que convierte la resistencia inicial en adopción.


______________

[^cap-18]: ver el capítulo 18 — Pruebas de Migración
[^cap-15]: ver el capítulo 15 — La Estructura de los Servicios
[^debian-installer]: https://wiki.debian.org/DebianInstaller
[^cap-10]: ver el capítulo 10 — Formatos y Protocolos
[^cap-4]: ver el capítulo 4 — Resistencia al Cambio y Motivación
[^cap-23]: ver el capítulo 23 — Documentación del Proceso
[^tips]: ver la sección Tips
[^receta-distro]: ver el anexo Distribuciones GNU/Linux a la medida

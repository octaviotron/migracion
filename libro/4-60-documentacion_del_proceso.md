# Documentación del Proceso

Documenta todo: de este factor dependerá en gran medida la optimización de los esfuerzos en la migración. Una migración bien documentada deja un espacio donde se puedan consultar las configuraciones, topologías, soluciones y demás datos importantes para el futuro mantenimiento o escalabilidad de los sistemas de información de la organización migrada.

## Un sistema para documentar

En un sistema (una wiki es uno de ellos) se deben ir recopilando todas las informaciones pertinentes a los procesos, logros, resolución de problemas y datos que sean de relevancia para la generación de la documentación final del proceso. El capítulo El Laboratorio de Pruebas[^cap-6] recomienda una wiki (por ejemplo DokuWiki) para documentar y compartir anotaciones y registros, y un sistema de tickets para canalizar las peticiones de soporte o las incidencias de los usuarios.

La documentación debe vivir en un solo lugar, accesible para todo el equipo: no en archivos sueltos ni en la memoria de quien hizo cada cosa. Un documento que nadie sabe dónde está, o que nadie puede encontrar, es como si no existiera.

## Qué documentar

Si se documentan todos los procesos y las actividades realizadas, se tendrá un registro que abarca, al menos:

*  Las configuraciones y topologías de los servicios y de la red.
*  Las decisiones y sus motivos: qué alternativa se eligió en cada evaluación y por qué.
*  Las soluciones y recetas a los problemas encontrados.
*  Las incidencias reportadas por los usuarios y su resolución. El análisis del reporte de incidencias y la documentación de técnicas y soluciones es fundamental para avanzar progresivamente de manera segura, estable y controlada.
*  Todo cambio realizado al instalador o al sistema instalado en las estaciones de trabajo, cambios que conviene proveer mediante un servicio de Orquestación o Automatización de IT.
*  Las pruebas realizadas y sus resultados, como se describió en Pruebas de Migración[^cap-18].

## Cuándo documentar

La documentación no se hace al final de la migración, sino durante cada etapa: cada prueba, cada incidencia resuelta y cada receta se registra en el momento en que ocurre. Lo que no se anota en el momento, se olvida o se deforma.

Al final, el sistema reúne todo lo que hizo falta consultar y es la base del mantenimiento futuro.

## Para quién se documenta

La documentación no se escribe para quien la hace, sino para quien la leerá después:

*  El equipo que operará y mantendrá lo migrado, que necesita saber cómo quedó configurado cada servicio.
*  Quien se incorpore al equipo más tarde, que no estuvo en las decisiones y depende de lo escrito para entender.
*  La propia organización, que debe poder dar continuidad al trabajo aunque cambie de personas.

Una buena documentación hace que el conocimiento quede en la institución y no en la memoria de quien se va.

## El entregable final

Al terminar, conviene cerrar con un documento que reúna lo esencial: el mapa de la arquitectura, las configuraciones de los servicios, las recetas de instalación y las políticas de operación y seguridad. Es el manual que permitirá operar lo migrado sin depender de quien lo construyó.


______________

[^cap-6]: ver el capítulo 6 — El Laboratorio de Pruebas
[^cap-18]: ver el capítulo 18 — Pruebas de Migración

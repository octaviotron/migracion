# Evaluar el Sistema Operativo y el Escritorio

Un elemento indispensable en una migración a Software Libre es la distribución o versión del Sistema Operativo que se usará en los equipos, así como el escritorio (WM) que operarán los usuarios en su trabajo diario. Ambos se escogen aplicando el método descrito en el capítulo El Método de Evaluación[^cap-11].

Los criterios, pesos y resultados que se muestran en este capítulo son datos reales, según lo evaluado en el año en que estas versiones eran las últimas o las más actuales. Al aplicar el método hoy, se emplean las versiones vigentes de cada alternativa.

## La Distribución

A la hora de elegir la distribución es bueno tener en cuenta los siguientes aspectos:

**Ciclos de Desarrollo y Duración del Soporte**

Ubuntu publica 2 versiones por año y cada 2 años una versión con soporte extendido (LTS, *Long Term Support*), que es la recomendada para entornos de producción por su ciclo prolongado de actualizaciones de seguridad.

Fedora trae siempre las más recientes versiones de los programas y el soporte brindado por sus desarrolladores es sólo para la última edición (fijado en un lapso de 6 meses). Es una distribución orientada a quienes necesitan lo más nuevo, no a la estabilidad a largo plazo.

Debian GNU/Linux tiene principalmente 3 versiones publicadas:

*  **Estable** (*stable*): la recomendada para producción; recibe sólo actualizaciones de seguridad.
*  **En pruebas** (*testing*): la futura versión estable, donde los paquetes se prueban antes de pasar a estable.
*  **Inestable** (*unstable*): donde se desarrollan los paquetes más recientes; no está destinada a producción.

| Distribución | Ciclo de desarrollo | Soporte | Orientación |
|---|---|---|---|
| Ubuntu | 2 versiones por año; cada 2 años una LTS | Prolongado en la LTS | Facilidad de instalación |
| Fedora | 2 versiones por año | Sólo la última edición | Las versiones más recientes |
| Debian | 3 ramas (estable, testing, unstable) | Prolongado en la estable | Estabilidad y uso exclusivo de Software Libre |

**Estabilidad / Funcionalidad**

Las nuevas versiones de un programa informático, en especial las herramientas que ejecutan los usuarios en la interfaz gráfica, normalmente proveen mayores o mejores funcionalidades.

Ahora bien, por ser reciente no es posible conocer posibles fallas que pasaron desapercibidas durante su desarrollo.

Es normal que para cualquier producto de software aparezcan parches o actualizaciones.

En el mundo del Software Libre frecuentemente los programas tienen más de una versión oficial: la versión estable y versiones de desarrollo. A veces la distribución sigue un modelo *rolling-release*, en el que no hay versiones puntuales sino una sola rama que se actualiza continuamente; este modelo entrega siempre lo más nuevo, pero a costa de una estabilidad menor, por lo que no se recomienda para los escritorios de una organización.

**Funcionalidad vs. Conveniencia**

Migrar a Software Libre significa algo más que cambiar una tecnología por otra, un programa por otro, un nombre por otro. Más que ser obvio es fundamental que el Software Libre no es el Software Privativo y precisamente a lo que compone esta diferencia hay que prestar atención.

Hay distribuciones que, por conveniencia, incluyen o facilitan la instalación de componentes privativos (controladores, códecs, firmware) para que "todo funcione" de inmediato. La comodidad de ese primer momento se paga después con las mismas restricciones, la misma opacidad y las mismas puertas traseras que se describieron en los capítulos anteriores[^caps-1-3]. Por eso se recomienda:

*  Usar sólo Software Libre: "Software Libre mientras sea posible, Software Privativo mientras haya dependencia".
*  Documentar todo cambio realizado al instalador o al sistema instalado en las estaciones de trabajo y estas modificaciones proveerlas mediante un servicio de Orquestación o Automatización de IT.
*  Actualizar sólo cuando sea para reforzar la continuidad operativa de la organización, se recomienda aplicar exclusivamente actualizaciones de seguridad del sistema operativo. No se recomienda una política de actualizaciones automáticas ni ascenso del número de versión de los programas sin haber suficientemente evaluado su implicación con los demás sistemas y con la red.

### Aplicación del método de evaluación

Para escoger la distribución se aplicó el método del capítulo anterior[^cap-11], con las siguientes categorías:

| Categoría | Peso |
|---|---|
| Sistema Operativo | 10% |
| Soporte | 30% |
| Administración de Software | 5% |
| Documentación | 25% |
| Funcionamiento en el Hardware | 30% |
| **Total** | **100%** |

Cada categoría se descompone en funciones, con su peso dentro de la categoría:

| Categoría | Función | Peso |
|---|---|---|
| Sistema Operativo | Última versión del kernel publicada | 50% |
| Sistema Operativo | Última versión del kernel con soporte a largo término (LTS) | 40% |
| Sistema Operativo | Versión mínima del kernel requerida por el hardware | 10% |
| Soporte | Soporte corporativo | 30% |
| Soporte | Soporte comunitario | 20% |
| Soporte | Presencia en el país | 10% |
| Soporte | Soporte a largo término (LTS) | 40% |
| Administración de Software | Paquetería DEB | 50% |
| Administración de Software | Paquetería RPM | 50% |
| Documentación | Cantidad | 40% |
| Documentación | Calidad | 40% |
| Documentación | Foros, listas y chat | 20% |
| Funcionamiento en el Hardware | Funciona en el hardware de la organización | 100% |

El resultado de la evaluación, en la escala de 1 a 7, fue el siguiente:

| Distribución | Puntuación (1 a 7) | Porcentaje |
|---|---|---|
| Debian | 6,44 | 92,0% |
| Linux Mint | 5,88 | 84,0% |
| openSUSE | 5,18 | 74,0% |
| Fedora | 4,83 | 69,0% |
| Ubuntu | 4,83 | 69,0% |

Calificando positivamente las distribuciones que superan el 70% (4,9 puntos), Debian obtuvo la mayor puntuación. Además de ser la base de la que se derivan muchas otras distribuciones y de permitir instalar exclusivamente Software Libre, su sistema de paquetería (DEB) es el que usan la mayoría de las modificaciones de GNU/Linux.

## El Escritorio (WM)

Para la evaluación del comportamiento y adaptabilidad de las interfaces gráficas existentes en el sistema operativo GNU/Linux, se recomienda estudiar los escritorios más usados y de mayor aceptación por la comunidad de Software Libre, siendo estos los que vienen en la mayoría de las distribuciones de GNU/Linux a nivel mundial:

*  Gnome Shell: Escritorio novedoso y sobrio, con una experiencia de usuario distinta y poderosa. GNOME es el acrónimo de (GNU Network Object Model Environment) es un entorno compuesto enteramente de software libre.
*  KDE: desarrollado por un equipo internacional que coopera en la distribución de software libre y de código abierto para computadoras de escritorio y portátiles, está orientado a facilitar la compatibilidad con pantallas de dispositivos móviles.
*  Cinnamon: desarrollado inicialmente por Linux Mint, Cinnamon está inspirado en el comportamiento de GNOME 2 con lo cual se busca ofrecer un entorno más tradicional y por tanto con menor impacto para los usuarios habituados a otros sistemas.
*  Mate: Este desarrollo es un *fork* de GNOME 2. Mantiene un aspecto conservador y simple. Es el que tiene mayor integración con las herramientas de accesibilidad en GNU/Linux.

### Aplicación del método de evaluación

Para escoger el escritorio se aplicó el mismo método, con estas categorías:

| Categoría | Peso |
|---|---|
| Interfaz | 65% |
| Notificaciones | 10% |
| Multimedia | 10% |
| Carpetas y Archivos | 10% |
| Mantenimiento | 5% |
| **Total** | **100%** |

Cada categoría se descompone en funciones, con su peso dentro de la categoría:

| Categoría | Función | Peso |
|---|---|---|
| Interfaz | Selección de Temas | 10% |
| Interfaz | Efectos y Animaciones | 5% |
| Interfaz | Reinicio de Interfaz | 2% |
| Interfaz | Escritorios Virtuales | 3% |
| Interfaz | Acceso Directo al Escritorio | 10% |
| Interfaz | Abrir Archivo Con Aplicaciones Preferidas | 10% |
| Interfaz | Evaluación de Idioma | 10% |
| Interfaz | Tema visual similar a Windows | 15% |
| Interfaz | Comportamiento similar a Windows | 15% |
| Interfaz | Espacio necesario en Disco | 2% |
| Interfaz | Mínimo de Memoria requerido | 2% |
| Interfaz | Mínima velocidad de CPU requerida | 2% |
| Interfaz | Requiere aceleración gráfica | 4% |
| Interfaz | Accesibilidad (integración con ORCA) | 10% |
| Notificaciones | Impresión | 50% |
| Notificaciones | Actualizaciones | 10% |
| Notificaciones | Medios Extraíbles | 40% |
| Multimedia | Reproducir Audio y Video | 30% |
| Multimedia | Editar Audio y Video | 5% |
| Multimedia | Grabar Audio y Video | 5% |
| Multimedia | Visor y editor de Imágenes | 20% |
| Multimedia | Reproducir y Copiar CD/DVD | 20% |
| Multimedia | Abrir y Copiar contenedores ISO | 5% |
| Multimedia | RIP CD/DVD | 5% |
| Multimedia | Convertidor de formatos multimedia | 5% |
| Multimedia | Grabar Escritorio | 2% |
| Multimedia | Video Conferencia | 3% |
| Carpetas y Archivos | Copiar, pegar, cortar | 30% |
| Carpetas y Archivos | Cifrar carpetas y archivos | 20% |
| Carpetas y Archivos | Validador de HASH | 5% |
| Carpetas y Archivos | Renombrar en lotes | 5% |
| Carpetas y Archivos | Buscar Carpetas y Archivos | 20% |
| Carpetas y Archivos | Compresores | 20% |
| Mantenimiento | Provee Información detallada del Sistema | 30% |
| Mantenimiento | Mantenimiento de disco (sectores dañados) | 40% |
| Mantenimiento | Monitor de sistema (RAM, CPU, disco, etc.) | 30% |

El resultado de la evaluación, en la escala de 1 a 7, fue el siguiente:

| Escritorio | Puntuación (1 a 7) | Porcentaje |
|---|---|---|
| KDE | 5,26 | 75,1% |
| Gnome | 5,31 | 75,9% |
| Cinnamon | 5,62 | 80,3% |
| Mate | 5,42 | 77,5% |

Fijado el mínimo aceptable en 80% (5,6 puntos), Cinnamon fue el único escritorio que lo superó, por lo que resultó seleccionado.


______________

[^cap-11]: ver el capítulo 11 — El Método de Evaluación
[^caps-1-3]: ver los capítulos 1, 2 y 3

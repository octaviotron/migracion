# Plantilla de Método de Evaluación

Este anexo describe cómo se estructura la plantilla (el instrumento en hoja de cálculo) del método de evaluación del capítulo El Método de Evaluación[^cap-11]. No se incluye una plantilla vacía: se toman como muestra las hojas de cálculo reales incluidas en `plantillas/` —la matriz de distribuciones, la de hardware y la de escritorios—, que siguen todas la misma estructura explicada a continuación.

## Estructura de la plantilla

La plantilla es una matriz en hoja de cálculo:

*  **Filas**: las categorías y, debajo de cada una, sus sub-criterios. Cada categoría aparece fusionada sobre sus sub-criterios.
*  **Columnas**: una columna de peso para la categoría, una de peso para el sub-criterio y una columna de puntuación por cada opción a evaluar.

## Categorías y Sub-criterios

*  **Categorías**: el primer nivel de criterios. Cada una tiene un peso que representa su importancia relativa; la suma de todos los pesos debe ser 100% (o 1).
*  **Sub-criterios**: las funciones que descomponen cada categoría. Cada una tiene un peso dentro de su categoría; la suma de los pesos de cada categoría debe ser 100% (o 1).

## Puntuación

Cada sub-criterio se puntúa de 1 a 7 para cada opción (escala descrita en el capítulo El Método de Evaluación[^cap-11]), escribiendo la nota en la columna de la opción correspondiente.

## Ponderación y Selección

El aporte de cada sub-criterio es `nota × peso del sub-criterio × peso de la categoría`; la suma de todos los aportes da el total (1 a 7) de cada opción. Se aplica un umbral (por ejemplo, 80% = 5,6) y se elige la opción de mayor puntuación que lo supere.

## Ejemplos de muestra

Las tres hojas de cálculo incluidas en `plantillas/` son ejemplos ya llenos de esta estructura:

*  `matriz_evaluacion_distribuciones.ods` — evalúa las distribuciones (sistema operativo, soporte, administración, documentación y hardware).
*  `matriz_evaluacion_hardware.ods` — evalúa el hardware (disco duro, GPU, RAM, CPU y kernel).
*  `matriz_evaluacion_escritorios.ods` — evalúa los escritorios (interfaz, notificaciones, multimedia, carpetas y archivos y mantenimiento).

## Ejemplo: evaluación del escritorio

La matriz de escritorios es la más completa. Sus categorías fueron:

| Categoría | Peso |
|---|---|
| Interfaz | 65% |
| Notificaciones | 10% |
| Multimedia | 10% |
| Carpetas y Archivos | 10% |
| Mantenimiento | 5% |

Cada categoría se descompone en sub-criterios con su peso. Por ejemplo, la categoría "Interfaz" se separó así:

| Sub-criterio | Peso |
|---|---|
| Selección de temas | 10% |
| Efectos y animaciones | 5% |
| Reinicio de interfaz | 2% |
| Escritorios virtuales | 3% |
| Acceso directo al escritorio | 10% |
| Abrir archivo con aplicaciones preferidas | 10% |
| Evaluación de idioma | 10% |
| Tema visual similar a Windows | 15% |
| Comportamiento similar a Windows | 15% |
| Espacio necesario en disco | 2% |
| Memoria requerida | 2% |
| Velocidad de CPU requerida | 2% |
| Requiere aceleración gráfica | 4% |
| Accesibilidad | 10% |
| **Total** | **100%** |

Esta separación se aplica a cada categoría principal. La categoría "Mantenimiento", por ejemplo, se descompuso así:

| Sub-criterio | Peso |
|---|---|
| Información detallada del sistema | 30% |
| Mantenimiento de disco (sectores dañados) | 40% |
| Monitor de sistema (RAM, CPU, disco) | 30% |
| **Total** | **100%** |

A su vez, la matriz se aplica para cada tema evaluado —en este caso, uno por cada escritorio: KDE, Gnome, Cinnamon y Mate—. Puntuando cada sub-criterio de 1 a 7 y ponderando, el resultado fue:

| Escritorio | Total (1 a 7) | Porcentaje |
|---|---|---|
| KDE | 5,26 | 75,1% |
| Gnome | 5,31 | 75,9% |
| Cinnamon | 5,62 | 80,3% |
| Mate | 5,42 | 77,5% |

Cinnamon fue el único que superó el umbral del 80% (5,6 puntos), por lo que resultó seleccionado.


______________

[^cap-11]: ver el capítulo 11 — El Método de Evaluación

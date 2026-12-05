# El Método de Evaluación

En el proceso de migración se sustituye un conjunto de programas por otros. Es un aspecto característico del Software Libre la diversidad de alternativas para cada necesidad y por tanto es fundamental para el éxito de una migración saber escoger la mejor opción para uno u otro componente.

Para encontrar esta "mejor" alternativa es aconsejable evitar criterios de selección subjetivos, pues pueden estar orientados únicamente por el gusto o incluso la simpatía con la imagen del producto y de esta manera no necesariamente resultará seleccionada la alternativa idónea o al menos la más apropiada para integrarse con los sistemas existentes.

A continuación se propone un método para orientar esta selección. Es aplicable a cualquier conjunto de alternativas donde se necesite tomar una decisión acertada: un programa, un dispositivo, un servicio o cualquier elemento que requiera ser seleccionado entre varias opciones similares. Este método se aplica en los capítulos siguientes[^caps-12-14] para escoger el sistema operativo y el escritorio (capítulo Evaluar el Sistema Operativo y el Escritorio[^cap-12]) y para elegir los servicios (Evaluar los Servicios de Infraestructura[^cap-13] y Evaluar los Servicios de Aplicación[^cap-14]).

## Opciones a Evaluar

Primero, se eligen arbitrariamente varias alternativas, incluyendo las que parezcan obvias, las más populares y cualquiera que proponga el equipo técnico. Cuanto mayor sea el número de posibles opciones se tendrá mayor amplitud y diversidad de elementos a evaluar y se evitará omitir candidatos que pudieran ser importantes y cuya pertinencia sólo se descubre después de realizar el proceso.

## Criterios de Evaluación

Una vez compuesta la lista de opciones, se deben definir los factores que se espera satisfacer con la elección y las funcionalidades deseadas con las cuales debe contar el producto seleccionado.

Este conjunto de criterios es propio y único para cada grupo de alternativas: serán muy diferentes los factores que se evalúan cuando se busca escoger un servicio de correo respecto a los que se toman en cuenta para seleccionar un escritorio, y a su vez estos dos serán distintos a los relacionados con la selección de un IDE para desarrollar en un lenguaje determinado.

Estos criterios no se inventan: provienen del levantamiento de información de la parte anterior[^parte-2]. Cada atributo o función que levantaste —del hardware, del software, de los servicios y de los formatos y protocolos— es un candidato a criterio o sub-criterio de estas tablas.

Conviene organizar los criterios en dos niveles:

*  **Categorías**: agrupan los criterios de primer nivel. A cada una se le asigna un peso (porcentaje) que representa su importancia relativa dentro del conjunto; la suma de los pesos de todas las categorías es 100%.
*  **Funciones o sub-criterios**: descomponen cada categoría. A cada una se le asigna un peso (porcentaje) dentro de su propia categoría; la suma de los pesos de las funciones de cada categoría es 100%.

Así, el peso efectivo de una función es el producto de su peso por el peso de su categoría: una función que pesa 20% dentro de una categoría que pesa 50% aporta, en realidad, 10% del total.

## Puntuación

Cada función se evalúa, para cada opción, en una escala de 1 a 7, donde cada valor corresponde a una condición descrita:

1.  No disponible o no funciona.
2.  Muy deficiente.
3.  Disponible, pero con limitaciones importantes o un proceso complejo.
4.  Disponible con inconvenientes.
5.  Disponible y aceptable.
6.  Disponible y completo, con observaciones menores.
7.  Disponible de forma completa y esperada.

Es aconsejable acompañar cada puntuación de una justificación corta que explique por qué se otorgó, de manera que la evaluación quede documentada y pueda ser discutida.

La mayor puntuación debe reservarse para lo completo y esperado, no para lo común: si todo recibe 7, la escala pierde la capacidad de distinguir lo excepcionalmente bueno.

## Ponderación

La nota de cada función se multiplica por el peso de la función y por el peso de su categoría, y los resultados se suman para obtener el total de cada opción:

*ponderación = nota (1 a 7) × peso de la función × peso de la categoría*

El total resultante queda expresado en la misma escala de 1 a 7, y puede convertirse a porcentaje dividiéndolo entre 7.

## Selección

Finalmente, se definen umbrales expresados como porcentaje de la escala:

*  **mínimo aceptable**: las opciones que no lo superen se descartan como alternativas válidas (por ejemplo, 70%).
*  **nivel esperado**: sobre este valor se espera encontrar la opción ideal (por ejemplo, 80%).

En principio, la mayor puntuación es la más indicada para seleccionarse, aunque cualquier opción que supere el nivel esperado será igualmente una alternativa válida. De considerarse necesario, se puede repetir el proceso evaluando con otros criterios aquellas opciones con buena puntuación.


______________

[^caps-12-14]: ver los capítulos 12, 13 y 14
[^cap-12]: ver el capítulo 12 — Evaluar el Sistema Operativo y el Escritorio
[^cap-13]: ver el capítulo 13 — Evaluar los Servicios de Infraestructura
[^cap-14]: ver el capítulo 14 — Evaluar los Servicios de Aplicación
[^parte-2]: ver la Parte 2 — Preparar el Plan

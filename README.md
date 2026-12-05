# Ctrl + Alt + Libre

## Manual de migración a Software Libre

**Octavio Rossell Tabet** — octavio.rossell@gmail.com

- **Repositorio:** https://github.com/octaviotron/migracion
- **Edición:** Primera edición, 2027
- **Licencia:** Creative Commons Atribución-SinDerivadas 4.0 Internacional (CC BY-ND 4.0)
  — https://creativecommons.org/licenses/by-nd/4.0/

---

## Sobre el libro

*Ctrl + Alt + Libre* es un manual técnico-divulgativo, escrito en español latinoamericano,
que recorre el proceso completo de migrar una organización a Software Libre: desde los
fundamentos teóricos hasta la ejecución y la documentación final.

La convicción que estructura toda la obra es una sola: **el Software Libre es, ante todo, un
asunto de control**. Es el usuario quien controla el software, y no al revés; de ese control
se derivan la libertad, la seguridad, la privacidad, el ahorro y todos los demás beneficios.
Por eso el libro recomienda únicamente software libre y advierte de forma explícita cuando una
funcionalidad no tiene alternativa libre.

La obra no es un tratado imparcial: expone una postura a favor del Software Libre y crítica
del software privativo, y la defiende con ejemplos narrativos, citas de licencias reales y
referencias al material del Proyecto GNU.

## Estado del manuscrito

El manuscrito está redactado por completo: los 23 capítulos, los preliminares, los finales y
los dos anexos tienen contenido final. Quedan pendientes menores de revisión, que se registran
y gestionan en [`referencias/resumen_de_capitulos.md`](referencias/resumen_de_capitulos.md).

## Estructura del libro

El libro se organiza en partes. Los capítulos viven en `libro/`, un archivo Markdown por
capítulo, con la nomenclatura `parte-capitulo-titulo_del_capitulo.md` (`parte` de 0 a 6 y
`capitulo` en saltos de diez).

### Preliminares (Parte 0)

Portada, Dedicatoria, Agradecimientos e Índice. No figuran en el índice: su primera entrada
es el capítulo 1.

### Primera Parte — A modo de Introducción (capítulos 1–4)

1. Introducción
2. Las Cuatro Libertades
3. El Software que no es Libre
4. Resistencia al Cambio y Motivación

### Segunda Parte — Preparar el Plan: saber qué hace falta (capítulos 5–10)

5. Plan para tener un plan
6. El Laboratorio de Pruebas
7. El Hardware: Levantamiento y Clasificación
8. El Software: Levantamiento y Clasificación
9. Los Servicios: Levantamiento y Clasificación
10. Formatos y Protocolos

### Tercera Parte — Armar el Plan: evaluar lo que lo define (capítulos 11–17)

**Evaluar**

11. El Método de Evaluación
12. Evaluar el Sistema Operativo y el Escritorio
13. Evaluar los Servicios de Infraestructura
14. Evaluar los Servicios de Aplicación

**Diseñar el plan**

15. La Estructura de los Servicios
16. Diseño de Seguridad
17. Diseño de la Arquitectura y Plan de Ejecución

### Cuarta Parte — Ejecutar el Plan: migrar (capítulos 18–23)

18. Pruebas de Migración
19. Migración de Servicios
20. Migración de Escritorios: estación piloto y escalamiento
21. Aplicaciones Remotas
22. Operación y Seguridad de los Servicios
23. Documentación del Proceso

### Finales (Parte 5)

Tips, Glosario, Sobre el autor y Bibliografía.

### Anexos (Parte 6)

- Plantilla de Método de Evaluación
- Distribuciones GNU/Linux a la medida

## Estructura del repositorio

| Ruta | Contenido |
| :--- | :--- |
| `libro/` | Los capítulos del libro en Markdown (copia viva y única). |
| `libro/imgs/` | Capturas e imágenes referenciadas desde los capítulos. |
| `libro/plantillas/` | Matrices de evaluación en hoja de cálculo (`.ods`) que acompañan al anexo de la plantilla. |
| `referencias/` | Material de trabajo interno (no publicado): fuentes, matrices e informes originales y guías de edición. |
| `referencias/resumen_de_capitulos.md` | Estado y contenido real de cada capítulo (referencia de edición). |
| `referencias/voz_del_autor.md` | Guía de estilo y voz del autor para mantener la coherencia del texto. |
| `referencias/evaluacion/` | Matrices de evaluación (M001–M003) e informes de las dos primeras etapas (BCV01/BCV02). |
| `referencias/informes/` | Informes de la tercera etapa (BCV03): levantamiento, diseño, instalación y parametrización. |
| `referencias/distro/` | Receta y recursos para construir una distribución a la medida (fuente del anexo 6-20). |

## Convenciones editoriales

- **Referencias y enlaces:** las referencias cruzadas y las URL externas se escriben como
  notas al pie Pandoc —`[^id]` en el cuerpo y `[^id]: referencia` al final de cada capítulo—.
  Las referencias a capítulos usan `[^cap-N]` ("ver el capítulo N — Título"); las URL externas
  usan identificadores descriptivos.
- **Tratamiento del lector:** segunda persona "tú" (nunca "usted").
- **Autoría y licencia:** solo en Portada (0-10) y Sobre el autor (5-30); ningún capítulo
  lleva byline.
- **Imágenes:** referenciadas como `![…](imgs/…)`, sin nota al pie.
- **Recomendación de software:** solo software libre; cuando no hay alternativa libre, se
  advierte de forma explícita.

## Edición y compilación

El manuscrito se edita en Markdown, capítulo a capítulo. El orden de lectura y el estado de
cada capítulo se mantienen en [`referencias/resumen_de_capitulos.md`](referencias/resumen_de_capitulos.md).

Para compilar el libro en un único documento, los capítulos se concatenan y se procesan con
Pandoc usando `--file-scope` (varios capítulos definen los mismos identificadores `[^cap-N]`):

```bash
cat libro/*.md | pandoc -f markdown --file-scope -o libro.pdf
```

## Licencia

© 2027 Octavio Rossell Tabet. Esta obra está bajo una Licencia Creative Commons
Atribución-SinDerivadas 4.0 Internacional: https://creativecommons.org/licenses/by-nd/4.0/

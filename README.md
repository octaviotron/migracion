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
los dos anexos tienen contenido final. Quedan pendientes menores de revisión.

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


## Edición y compilación

El manuscrito se edita en Markdown, capítulo a capítulo. Para compilar el libro en un único
PDF se procesan los capítulos de `libro/` con Pandoc:

```bash
pandoc --file-scope \
  --resource-path=libro \
  --lua-filter=convert/drop-hrule.lua \
  -V lang=es \
  -V geometry:margin=1in \
  --pdf-engine=xelatex \
  -M title-meta="Ctrl + Alt + Libre" \
  -M author-meta="Octavio Rossell Tabet" \
  libro/*.md -o convert/ctrl-alt-libre.pdf
```

Cada opción:

- `--file-scope` — procesa cada capítulo por separado, de modo que las notas al pie que se
  repiten entre capítulos (los `[^cap-N]`) no choquen entre sí.
- `--resource-path=libro` — resuelve las imágenes referenciadas como `imgs/…`.
- `--lua-filter=convert/drop-hrule.lua` — elimina los separadores `______________` que en el
  código fuente delimitan el bloque de notas de cada capítulo, para que no aparezcan como líneas
  sueltas en el PDF.
- `--pdf-engine=xelatex` — compila con soporte completo de Unicode (acentos, `—`, `“…”`).
- `-M title-meta` y `-M author-meta` — fijan los metadatos del PDF (título y autor) sin
  añadir una portada duplicada (la portada ya está en el capítulo 0-10).

## Licencia

© 2027 Octavio Rossell Tabet. Esta obra está bajo una Licencia Creative Commons
Atribución-SinDerivadas 4.0 Internacional: https://creativecommons.org/licenses/by-nd/4.0/

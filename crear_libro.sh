#!/usr/bin/env bash
#
# crear_libro — Genera el PDF del libro "Ctrl + Alt + Libre".
#
# Realiza tres pasos:
#   1. Compila los capítulos de libro/ con Pandoc.
#   2. Convierte la portada (libro/imgs/portada.jpg) a una página PDF de tamaño carta.
#   3. Antepone la portada al libro y deja el resultado en convert/ctrl-alt-libre.pdf.
#
# Requiere: pandoc, xelatex, ImageMagick (convert o magick) y Ghostscript (gs).
#
set -euo pipefail

# Directorio raíz del repositorio (donde vive este script).
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$ROOT"

# Herramienta de conversión de imágenes (ImageMagick 6 usa `convert`, 7 usa `magick`).
if command -v convert >/dev/null 2>&1; then
  IMGCONV="convert"
elif command -v magick >/dev/null 2>&1; then
  IMGCONV="magick"
else
  echo "Error: se requiere ImageMagick (convert o magick)." >&2
  exit 1
fi

mkdir -p convert

# Directorio temporal para los archivos intermedios.
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

echo "1/3 Compilando el libro…"
pandoc --file-scope \
  --resource-path=libro \
  --lua-filter=convert/drop-hrule.lua \
  --lua-filter=convert/estilo.lua \
  -H convert/header.tex \
  -V lang=es \
  -V geometry:margin=1in \
  --pdf-engine=xelatex \
  -M title-meta="Ctrl + Alt + Libre" \
  -M author-meta="Octavio Rossell Tabet" \
  libro/*.md \
  -o "$TMP/cuerpo.pdf"

echo "2/3 Generando la portada…"
"$IMGCONV" -density 72 libro/imgs/portada.jpg -resize 612x792! "$TMP/caratula.pdf"

echo "3/3 Anteponiendo la portada y fijando metadatos…"
gs -dBATCH -dNOPAUSE -q -sDEVICE=pdfwrite \
  -sOutputFile=convert/ctrl-alt-libre.pdf \
  -c "[/Title (Ctrl + Alt + Libre) /Author (Octavio Rossell Tabet) /DOCINFO pdfmark" \
  -f "$TMP/caratula.pdf" "$TMP/cuerpo.pdf"

echo "Listo: convert/ctrl-alt-libre.pdf"

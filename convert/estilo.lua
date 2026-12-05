-- Filtro de estilo para Pandoc (Ctrl + Alt + Libre).
-- Responsabilidades:
--   * Código: sin resaltado de sintaxis (tema claro uniforme).
--   * Imágenes: figuras centradas con borde negro y padding (fcolorbox).
--   * Portada: la primera sección se centra vertical y horizontalmente en una titlepage.

----------------------------------------------------------------------
-- Código: sin resaltado de sintaxis
----------------------------------------------------------------------
function CodeBlock(el)
  el.classes = {}
  el.attributes = {}
  return el
end

----------------------------------------------------------------------
-- Imágenes: figuras centradas con borde negro y padding
----------------------------------------------------------------------

-- Envuelve una imagen en \begin{center} \fcolorbox{black}{white}{...} \end{center}.
local function construir_figura(img)
  return {
    pandoc.RawBlock("latex", "\\begin{center}"),
    pandoc.Para({
      pandoc.RawInline("latex", "\\fcolorbox{black}{white}{"),
      img,
      pandoc.RawInline("latex", "}")
    }),
    pandoc.RawBlock("latex", "\\end{center}")
  }
end

-- Expande una lista de imágenes en sus figuras correspondientes.
local function envolver_imagenes(imgs)
  local res = {}
  for _, img in ipairs(imgs) do
    for _, bloque in ipairs(construir_figura(img)) do
      table.insert(res, bloque)
    end
  end
  return res
end

-- Párrafos que solo contienen imágenes (varias imágenes juntas).
function Para(el)
  local imgs = {}
  for _, inl in ipairs(el.content) do
    if inl.t == "Image" then
      table.insert(imgs, inl)
    elseif inl.t ~= "Space" and inl.t ~= "SoftBreak" then
      return nil
    end
  end
  if #imgs == 0 then
    return nil
  end
  return envolver_imagenes(imgs)
end

-- Figuras implícitas (una imagen sola en su párrafo).
function Figure(el)
  local imgs = {}
  for _, bloque in ipairs(el.content) do
    if bloque.t == "Plain" or bloque.t == "Para" then
      for _, inl in ipairs(bloque.content) do
        if inl.t == "Image" then
          table.insert(imgs, inl)
        end
      end
    end
  end
  if #imgs == 0 then
    return nil
  end
  return envolver_imagenes(imgs)
end

----------------------------------------------------------------------
-- Portada: la primera sección se centra vertical y horizontalmente
----------------------------------------------------------------------

-- Convierte un encabezado en un párrafo con un estilo de fuente dado,
-- evitando que titlesec justifique el título e ignore el centrado.
local function como_parrafo(el, fuente)
  local res = { pandoc.RawInline("latex", "\\begingroup" .. fuente .. " ") }
  for _, inl in ipairs(el.content) do
    table.insert(res, inl)
  end
  table.insert(res, pandoc.RawInline("latex", "\\par\\endgroup"))
  return pandoc.Para(res)
end

-- La portada ocupa el primer capítulo (libro/0-10-portada.md). Se detecta por la
-- posición de los encabezados: el primer H1 abre la titlepage y el segundo H1 la
-- cierra (dando paso a la Dedicatoria).
local h1_count = 0
local subtitulo_hecho = false

function Header(el)
  if el.level == 1 then
    h1_count = h1_count + 1
    if h1_count == 1 then
      return {
        pandoc.RawBlock("latex",
          "\\begin{titlepage}\n\\thispagestyle{plain}\n\\centering\n\\vspace*{\\fill}"),
        como_parrafo(el, "\\LARGE\\bfseries"),
        pandoc.RawBlock("latex", "\\vspace{1.5em}")
      }
    elseif h1_count == 2 then
      return {
        pandoc.RawBlock("latex",
          "\\vspace*{\\fill}\n\\end{titlepage}\n\\setcounter{page}{2}"),
        el
      }
    end
  elseif el.level == 2 and not subtitulo_hecho then
    subtitulo_hecho = true
    return {
      como_parrafo(el, "\\Large\\bfseries"),
      pandoc.RawBlock("latex", "\\vspace{2em}")
    }
  end
end

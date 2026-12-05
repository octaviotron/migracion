-- Filtro de estilo para Pandoc.
-- 1) Envuelve la portada (primera sección) en una página centrada vertical y horizontalmente.
-- 2) Convierte las imágenes en figuras centradas con borde negro y padding (fcolorbox).
-- 3) Quita el resaltado de sintaxis del código (tema claro uniforme).

-- 3) Sin resaltado de sintaxis
function CodeBlock(el)
  el.classes = {}
  el.attributes = {}
  return el
end

-- 2) Construye una figura centrada con borde negro y padding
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

-- Párrafos que solo contienen imágenes (varias imágenes juntas)
function Para(el)
  local imgs = {}
  local solo = true
  for _, inl in ipairs(el.content) do
    if inl.t == "Image" then
      table.insert(imgs, inl)
    elseif inl.t == "Space" or inl.t == "SoftBreak" then
      -- ignorar espacios y saltos suaves
    else
      solo = false
      break
    end
  end
  if not solo or #imgs == 0 then
    return nil
  end
  local res = {}
  for _, img in ipairs(imgs) do
    for _, b in ipairs(construir_figura(img)) do
      table.insert(res, b)
    end
  end
  return res
end

-- Figuras implícitas (una imagen sola en su párrafo)
function Figure(el)
  local imgs = {}
  local function recolectar(bloques)
    for _, b in ipairs(bloques) do
      if b.t == "Plain" or b.t == "Para" then
        for _, inl in ipairs(b.content) do
          if inl.t == "Image" then
            table.insert(imgs, inl)
          end
        end
      end
    end
  end
  recolectar(el.content)
  if #imgs == 0 then
    return nil
  end
  local res = {}
  for _, img in ipairs(imgs) do
    for _, b in ipairs(construir_figura(img)) do
      table.insert(res, b)
    end
  end
  return res
end

-- 1) Portada: título y subtítulo como párrafos centrados (evita que titlesec
--    justifique los títulos e ignore el centrado), dentro de un titlepage
--    con centrado vertical.
local h1_count = 0
local subtitle_done = false

local function como_parrafo(el, fuente)
  local res = { pandoc.RawInline("latex", "{" .. fuente .. " ") }
  for _, inl in ipairs(el.content) do
    table.insert(res, inl)
  end
  table.insert(res, pandoc.RawInline("latex", "\\par}"))
  return pandoc.Para(res)
end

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
  elseif el.level == 2 and not subtitle_done then
    subtitle_done = true
    return {
      como_parrafo(el, "\\Large\\bfseries"),
      pandoc.RawBlock("latex", "\\vspace{2em}")
    }
  end
end

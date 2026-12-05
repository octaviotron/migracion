-- Filtro de compilación para Pandoc.
-- Elimina las líneas horizontales `______________` que en el código fuente separan el
-- cuerpo del capítulo del bloque de notas al pie, para que no aparezcan como líneas
-- sueltas al final de cada capítulo en el PDF compilado.
return {
  { HorizontalRule = function() return {} end }
}

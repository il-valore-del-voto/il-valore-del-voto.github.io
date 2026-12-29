-- Quarto ricava titolo, descrizione e immagine dal frontespizio di ogni pagina.
function Meta(meta)
  if not meta.image then return end
  local base = pandoc.utils.stringify(meta["social-base"]):gsub("/$", "")
  local page = pandoc.path.make_relative(quarto.doc.input_file, quarto.project.directory)
  page = page:gsub("\\", "/"):gsub("%.qmd$", ".html"):gsub("index%.html$", "")
  local tags = '<meta property="og:type" content="website">\n'
    .. '<meta property="og:url" content="' .. base .. '/' .. page .. '">'
  meta["header-includes"] = meta["header-includes"] or pandoc.List()
  table.insert(meta["header-includes"], pandoc.RawBlock("html", tags))
  return meta
end

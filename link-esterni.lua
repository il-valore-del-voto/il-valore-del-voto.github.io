-- apre i link esterni in una nuova scheda anche senza JavaScript
function Link(el)
  if el.target:match("^https?://") then
    el.attributes["target"] = "_blank"
    el.attributes["rel"] = "noopener"
  end
  return el
end

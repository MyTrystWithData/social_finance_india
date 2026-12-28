function Link(el)
  -- Match Pandoc's auto-generated citation anchors (#ref-...)
  if el.target:match("^#ref%-") then
    -- From report/*.qmd, the central references page is one level up
    el.target = "../references.html" .. el.target
  end
  return el
end

-- link_to_refs.lua
function Pandoc(doc)
  return doc:walk {
    Link = function(el)
      if el.target and el.target:match("^#ref%-") then
        el.target = "../references.html" .. el.target
        el.classes:insert("cite-link")
      end
      return el
    end
  }
end
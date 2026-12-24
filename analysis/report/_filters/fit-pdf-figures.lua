-- knitr's fig.retina setting stamps every figure with a pixel width.
-- LaTeX reads it as a physical size wider than the page, so the figure
-- is cropped. Without the width, Pandoc's own template scales any
-- figure that is too large down to the text block.
function Image(img)
  if not quarto.doc.is_format('latex') then
    return nil
  end
  local width = img.attributes['width']
  if width and width:match('^%d+%.?%d*p?x?$') then
    img.attributes['width'] = nil
    return img
  end
end

# Extract the outline of one or more characters as polygon coordinates
glyph <- function(glyph, family = "serif", face = "regular", tolerance = 0.02) {
  face <- match.arg(face, c("regular", "bold", "italic", "bolditalic"))

  font <- systemfonts::match_fonts(
    family,
    italic = face %in% c("italic", "bolditalic"),
    weight = if (face %in% c("bold", "bolditalic")) "bold" else "normal"
  )
  # A large size keeps the advance widths precise; outlines are drawn at size 1
  info <- systemfonts::glyph_info(
    glyph,
    path = font$path,
    index = font$index,
    size = 1000
  )

  # size = 1 gives outlines at roughly unit scale
  outlines <- systemfonts::glyph_outline(
    info$index,
    font$path,
    font$index,
    size = 1,
    tolerance = tolerance
  )

  n <- nrow(info)
  # Lay glyphs out left to right using each glyph's advance width
  x_offset <- c(0, cumsum(info$x_advance / 1000)[-n])
  outlines$x <- outlines$x + x_offset[outlines$glyph]

  # Give every contour a unique id across glyphs; glyphs without outlines
  # (e.g. spaces) get zero
  max_contour <- rep(0, n)
  max_contour[unique(outlines$glyph)] <- tapply(
    outlines$contour,
    outlines$glyph,
    max
  )
  contour_offset <- c(0, cumsum(max_contour)[-n])
  outlines$contour <- outlines$contour + contour_offset[outlines$glyph]

  outlines$glyph <- info$glyph[outlines$glyph]

  tibble::as_tibble(outlines)
}

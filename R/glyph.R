# Extract the outline of a single character as polygon coordinates
glyph <- function(glyph, family = "serif", face = "regular", tolerance = 0.02) {
  if (nchar(glyph) > 1) {
    stop(
      "'glyph' only takes one character, input '",
      glyph,
      "' is more than one character"
    )
  }
  face <- match.arg(face, c("regular", "bold", "italic", "bolditalic"))

  font <- systemfonts::match_fonts(
    family,
    italic = face %in% c("italic", "bolditalic"),
    weight = if (face %in% c("bold", "bolditalic")) "bold" else "normal"
  )
  info <- systemfonts::glyph_info(glyph, path = font$path, index = font$index)

  # size = 1 gives outlines at roughly unit scale
  systemfonts::glyph_outline(
    info$index,
    font$path,
    font$index,
    size = 1,
    tolerance = tolerance
  ) |>
    dplyr::mutate(glyph = .env$glyph) |>
    tibble::as_tibble()
}

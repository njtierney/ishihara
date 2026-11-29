#' Create a text polygon
#'
#' @param glyph text input - use only one character
#' @param family font family - see [systemfonts::system_fonts()]
#' @param face Font face, possible values are "regular", "bold", "italic" and
#'   "bolditalic".
#' @param tolerance The deviation tolerance for decomposing bezier curves of
#'   the glyph. Smaller values give smoother text outlines. The default of
#'   0.02 is usually enough.
#' @return tibble with columns `glyph`, `contour`, `x`, and `y`
#' @export
#'
#' @examples
#' glyph("s")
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

  # size = 1 gives outlines at roughly unit scale, as fontr did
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

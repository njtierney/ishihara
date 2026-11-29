#' Create Ishihara data
#'
#' @param text character vector, only one character
#' @param text_prop - proportion of height of the text
#'
#' @return data frame of packed circles (columns `id`, `x`, `y`, `radius`)
#'   with an `in_text` column marking whether the text overlays each circle
#' @export
#'
#' @examples
#' ishihara_data("s")
ishihara_data <- function(text, text_prop = 0.5) {
  circle_plate <- create_circle_plate()
  # Pull in a vector font (and resize the font)
  letter <- glyph(text) |> font_rescale(circle_plate, prop = text_prop)
  # Flag the circles that the text intersects
  overlay_text_in_circle(circle_plate, letter)
}

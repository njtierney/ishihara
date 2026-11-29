#' Create Ishihara data
#'
#' @param text string of one or more characters to hide in the plate
#' @param text_prop proportion of the plate filled by the text; the text is
#'   scaled so its bounding box fits the plate in both dimensions
#' @param n number of circles in the plate
#'
#' @return data frame of packed circles (columns `id`, `x`, `y`, `radius`)
#'   with an `in_text` column marking whether the text overlays each circle
#' @export
#'
#' @examples
#' ishihara_data("s")
ishihara_data <- function(text, text_prop = 0.8, n = 1000) {
  circle_plate <- create_circle_plate(n)
  # Pull in a vector font (and resize the font)
  letter <- glyph(text) |> font_rescale(circle_plate, prop = text_prop)
  # Flag the circles that the text intersects
  overlay_text_in_circle(circle_plate, letter)
}

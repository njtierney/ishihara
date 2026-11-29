#' Plot the ishihara plate
#'
#' Each dot is coloured by sampling lightness at random, so the numeral can
#' only be distinguished from the background by hue, not brightness.
#'
#' @param overlayed_circle data frame of packed circles, as created by
#'   [ishihara_data()], with `x`, `y`, `radius`, and `in_text` columns
#' @param n_points number of vertices used to draw each circle
#' @param text_hue,background_hue hues of the text and background dots, in
#'   degrees on the colour wheel
#' @param lightness range of lightness values to sample from; deliberately the
#'   same for text and background dots so brightness carries no signal
#'
#' @export
gg_ishihara <- function(
  overlayed_circle,
  n_points = 50,
  text_hue = 30,
  background_hue = 130,
  lightness = c(45, 75)
) {
  n <- nrow(overlayed_circle)
  overlayed_circle$fill <- grDevices::hcl(
    h = ifelse(overlayed_circle$in_text, text_hue, background_hue),
    c = 100,
    l = stats::runif(n, min = lightness[[1]], max = lightness[[2]])
  )

  vertices <- packcircles::circleLayoutVertices(
    overlayed_circle,
    npoints = n_points,
    idcol = "id"
  )
  match_id <- match(vertices$id, overlayed_circle$id)
  vertices$in_text <- overlayed_circle$in_text[match_id]
  vertices$fill <- overlayed_circle$fill[match_id]

  ggplot2::ggplot(vertices) +
    ggplot2::geom_polygon(
      ggplot2::aes(x, y, group = id, fill = fill),
      colour = "white"
    ) +
    ggplot2::scale_fill_identity() +
    ggplot2::theme_void() +
    ggplot2::coord_fixed() +
    ggplot2::theme(legend.position = "none")
}

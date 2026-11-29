#' Plot the ishihara plate
#'
#' @param overlayed_circle data frame of packed circles, as created by
#'   [ishihara_data()], with `x`, `y`, `radius`, and `in_text` columns
#' @param n_points number of vertices used to draw each circle
#'
#' @export
gg_ishihara <- function(overlayed_circle, n_points = 50) {
  vertices <- overlayed_circle |>
    packcircles::circleLayoutVertices(npoints = n_points, idcol = "id") |>
    dplyr::left_join(overlayed_circle[c("id", "in_text")], by = "id") |>
    tibble::as_tibble()

  ggplot2::ggplot(vertices) +
    ggplot2::geom_polygon(
      ggplot2::aes(x, y, group = id, fill = in_text),
      colour = "white"
    ) +
    ggplot2::coord_fixed() +
    ggplot2::theme_void() +
    ggplot2::theme(legend.position = "none")
}

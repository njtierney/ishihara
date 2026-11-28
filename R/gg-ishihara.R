#' Plot the ishihara plate
#'
#' @param overlayed_circle overlayed circle
#'
#' @export
gg_ishihara <- function(overlayed_circle) {
  ggplot2::ggplot(overlayed_circle) +
    ggplot2::geom_polygon(
      ggplot2::aes(x, y, group = id, fill = in_text),
      colour = "white"
    ) +
    ggplot2::coord_fixed() +
    ggplot2::theme_void() +
    ggplot2::theme(legend.position = "none")
}

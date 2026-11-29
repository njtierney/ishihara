# Create circles of given areas that don't overlap. Circles are returned as
# centres and radii; vertices are only generated when plotting.
create_poly_packings <- function(areas) {
  n_circles <- length(areas)

  areas |>
    sample(n_circles) |>
    packcircles::circleProgressiveLayout() |>
    tibble::as_tibble() |>
    dplyr::mutate(id = dplyr::row_number())
}

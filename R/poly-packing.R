# Create polygons of given areas that don't overlap. Three points gives a
# triangle, and about 50 or more gives a convincing circle.
create_poly_packings <- function(areas, n_points) {
  n_circles <- length(areas)

  areas |>
    sample(n_circles) |>
    packcircles::circleProgressiveLayout() |>
    packcircles::circleLayoutVertices(npoints = n_points) |>
    tibble::as_tibble()
}

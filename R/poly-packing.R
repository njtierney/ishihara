# Create circles of given areas that don't overlap. Circles are returned as
# centres and radii; vertices are only generated when plotting.
create_poly_packings <- function(areas) {
  n_circles <- length(areas)

  layout <- packcircles::circleProgressiveLayout(sample(areas, n_circles))
  layout$id <- seq_len(nrow(layout))
  layout
}

# Create a plate of n randomly sized, non-overlapping circles
create_circle_plate <- function(n = 1000) {
  circle_vec <- sample(x = (c(25, 50, 125) / 100), size = n, replace = TRUE)

  create_poly_packings(areas = circle_vec)
}

# Scale a glyph so its bounding box covers `prop` of the largest circle
# inscribed in the plate, and center it on the plate
font_rescale <- function(font_df, circle_df, prop = 0.8) {
  x_range <- range(
    circle_df$x - circle_df$radius,
    circle_df$x + circle_df$radius
  )
  y_range <- range(
    circle_df$y - circle_df$radius,
    circle_df$y + circle_df$radius
  )
  radius <- min(diff(x_range), diff(y_range)) / 2

  # Scale so the corners of the text bounding box touch the circle
  half_width <- diff(range(font_df$x)) / 2
  half_height <- diff(range(font_df$y)) / 2
  scale <- radius / sqrt(half_width^2 + half_height^2)

  rescale <- function(v, target_range) {
    (v - mean(range(v))) * prop * scale + mean(target_range)
  }
  font_df$x <- rescale(font_df$x, x_range)
  font_df$y <- rescale(font_df$y, y_range)
  font_df
}

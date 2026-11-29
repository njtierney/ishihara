# Multiply glyph coordinates by a scaling factor
font_increase <- function(font_df, increase) {
  font_df |>
    dplyr::mutate(x = x * increase, y = y * increase)
}

# Center the glyph's bounding box on (x, y)
font_center <- function(font_df, x = 0, y = 0) {
  font_df |>
    dplyr::mutate(
      x = .data$x - mean(range(.data$x)) + .env$x,
      y = .data$y - mean(range(.data$y)) + .env$y
    )
}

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

  font_df |>
    font_increase(prop * scale) |>
    font_center(x = mean(x_range), y = mean(y_range))
}

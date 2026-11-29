# Multiply glyph coordinates by a scaling factor
font_increase <- function(font_df, increase) {
  font_df |>
    dplyr::mutate(x = x * increase, y = y * increase)
}

# Center glyph coordinates on (0, 0)
font_center <- function(font_df) {
  font_df |>
    dplyr::mutate_at(dplyr::vars(x, y), scale, scale = FALSE)
}

# Height spanned by the circle plate
circle_height <- function(circle) {
  diff(round(range(circle$y - circle$radius, circle$y + circle$radius)))
}

prop_circle_height <- function(prop, circle) {
  prop * circle_height(circle) * 2
}

# Scale a glyph to cover `prop` of the plate height and center it
font_rescale <- function(font_df, circle_df, prop = 0.8) {
  new_font_size <- prop_circle_height(prop, circle_df)

  font_df |>
    font_increase(new_font_size) |>
    font_center()
}

# Flag each circle that intersects the glyph outline
overlay_text_in_circle <- function(circle_df, glyph_df) {
  circle_df$in_text <- circles_intersect_polygon(
    circle_df$x,
    circle_df$y,
    circle_df$radius,
    glyph_df$x,
    glyph_df$y,
    glyph_df$contour
  )
  circle_df
}

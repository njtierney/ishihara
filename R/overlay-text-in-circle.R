# Flag each circle that intersects the glyph outline
overlay_text_in_circle <- function(circle_df, glyph_df) {
  circles <- circle_df |>
    dplyr::group_by(id) |>
    dplyr::summarise(
      cx = mean(x),
      cy = mean(y),
      r = sqrt(mean((x - mean(x))^2 + (y - mean(y))^2)),
      .groups = "drop"
    )

  circles$in_text <- circles_intersect_polygon(
    circles$cx,
    circles$cy,
    circles$r,
    glyph_df$x,
    glyph_df$y,
    glyph_df$contour
  )

  dplyr::left_join(circle_df, circles[c("id", "in_text")], by = "id") |>
    tibble::as_tibble()
}

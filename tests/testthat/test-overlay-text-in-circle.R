test_that("overlay_text_in_circle flags circles hit by the glyph", {
  circle_df <- data.frame(
    id = 1:2,
    x = c(0.5, 3),
    y = c(0.5, 3),
    radius = 0.1
  )
  glyph_df <- data.frame(
    x = c(0, 1, 1, 0),
    y = c(0, 0, 1, 1),
    contour = 1
  )

  out <- overlay_text_in_circle(circle_df, glyph_df)

  expect_named(out, c("id", "x", "y", "radius", "in_text"))
  expect_equal(out$in_text, c(TRUE, FALSE))
})

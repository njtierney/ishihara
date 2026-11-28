test_that("overlay_text_in_circle flags circles hit by the glyph", {
  angles <- seq(0, 2 * pi, length.out = 9)[-9]
  circle_df <- data.frame(
    id = rep(1:2, each = 8),
    x = c(0.5 + 0.1 * cos(angles), 3 + 0.1 * cos(angles)),
    y = c(0.5 + 0.1 * sin(angles), 3 + 0.1 * sin(angles))
  )
  glyph_df <- data.frame(
    x = c(0, 1, 1, 0),
    y = c(0, 0, 1, 1),
    contour = 1
  )

  out <- overlay_text_in_circle(circle_df, glyph_df)

  expect_named(out, c("id", "x", "y", "in_text"))
  expect_equal(out$in_text, rep(c(TRUE, FALSE), each = 8))
})

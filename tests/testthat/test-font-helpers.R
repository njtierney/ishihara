test_that("font_rescale() fits the bounding box within the plate circle", {
  circle_df <- data.frame(x = 0, y = 0, radius = 10)
  font_df <- data.frame(x = c(0, 4), y = c(0, 1))

  scaled <- font_rescale(font_df, circle_df, prop = 1)
  corners <- expand.grid(x = range(scaled$x), y = range(scaled$y))
  corner_distance <- sqrt(corners$x^2 + corners$y^2)
  expect_equal(max(corner_distance), 10)
})

test_that("font_rescale() centers the text on the plate", {
  circle_df <- data.frame(x = 5, y = -3, radius = 10)
  font_df <- data.frame(x = c(0, 1), y = c(0, 1))

  scaled <- font_rescale(font_df, circle_df, prop = 0.8)
  expect_equal(mean(range(scaled$x)), 5)
  expect_equal(mean(range(scaled$y)), -3)

  corners <- expand.grid(x = range(scaled$x), y = range(scaled$y))
  corner_distance <- sqrt((corners$x - 5)^2 + (corners$y + 3)^2)
  expect_equal(max(corner_distance), 0.8 * 10)
})

test_that("gg_ishihara vertexifies circles for plotting", {
  circle_df <- data.frame(
    id = 1:2,
    x = c(0.5, 3),
    y = c(0.5, 3),
    radius = 0.1,
    in_text = c(TRUE, FALSE)
  )

  p <- gg_ishihara(circle_df, n_points = 8)

  expect_s3_class(p, "ggplot")
  expect_named(p$data, c("x", "y", "id", "in_text"))
  expect_equal(nrow(p$data), 18)
  expect_equal(unique(p$data$in_text), c(TRUE, FALSE))
  expect_no_error(ggplot2::ggplot_build(p))
})

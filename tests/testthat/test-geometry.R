test_that("circles_intersect_polygon flags overlapping circles", {
  # unit square
  x <- c(0, 1, 1, 0)
  y <- c(0, 0, 1, 1)
  contour <- rep(1, 4)

  # centre inside
  expect_true(circles_intersect_polygon(0.5, 0.5, 0.1, x, y, contour))
  # far away
  expect_false(circles_intersect_polygon(2, 2, 0.1, x, y, contour))
  # edge within radius
  expect_true(circles_intersect_polygon(1.15, 0.5, 0.2, x, y, contour))
  # edge just outside radius
  expect_false(circles_intersect_polygon(1.25, 0.5, 0.2, x, y, contour))
  # circle contains the whole square
  expect_true(circles_intersect_polygon(0.5, 0.5, 5, x, y, contour))
})

test_that("points_in_polygon excludes holes", {
  # outer square with a square hole in the middle
  x <- c(0, 2, 2, 0, 0.75, 1.25, 1.25, 0.75)
  y <- c(0, 0, 2, 2, 0.75, 0.75, 1.25, 1.25)
  contour <- c(1, 1, 1, 1, 2, 2, 2, 2)

  expect_equal(
    points_in_polygon(c(0.5, 1), c(0.5, 1), x, y, contour),
    c(TRUE, FALSE)
  )
  # circle sitting inside the hole does not intersect
  expect_false(circles_intersect_polygon(1, 1, 0.1, x, y, contour))
  # circle overlapping the hole edge does intersect
  expect_true(circles_intersect_polygon(1, 1, 0.3, x, y, contour))
})

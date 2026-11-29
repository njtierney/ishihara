test_that("glyph() returns outline coordinates for one character", {
  s <- glyph("s")
  expect_s3_class(s, "data.frame")
  expect_named(s, c("glyph", "contour", "x", "y"))
  expect_equal(unique(s$glyph), "s")
  expect_gt(nrow(s), 0)
})

test_that("glyph() identifies multiple contours", {
  o <- glyph("o")
  expect_gt(length(unique(o$contour)), 1)
})

test_that("glyph() combines multiple characters side by side", {
  ab <- glyph("ab")
  expect_equal(unique(ab$glyph), c("a", "b"))
  expect_gt(min(ab$x[ab$glyph == "b"]), max(ab$x[ab$glyph == "a"]))
})

test_that("glyph() gives each character unique contour ids", {
  o <- glyph("o")
  oo <- glyph("oo")
  expect_equal(length(unique(oo$contour)), 2 * length(unique(o$contour)))
})

test_that("glyph() skips characters without outlines", {
  a_b <- glyph("a b")
  expect_equal(unique(a_b$glyph), c("a", "b"))
})

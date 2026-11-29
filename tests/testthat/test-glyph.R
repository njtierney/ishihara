test_that("glyph() returns outline coordinates for one character", {
  s <- glyph("s")
  expect_s3_class(s, "tbl_df")
  expect_named(s, c("glyph", "contour", "x", "y"))
  expect_equal(unique(s$glyph), "s")
  expect_gt(nrow(s), 0)
})

test_that("glyph() identifies multiple contours", {
  o <- glyph("o")
  expect_gt(length(unique(o$contour)), 1)
})

test_that("glyph() errors with more than one character", {
  expect_snapshot(glyph("ab"), error = TRUE)
})

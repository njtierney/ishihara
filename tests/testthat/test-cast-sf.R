test_that("cast_font_sf() creates one polygon per contour", {
  o <- glyph("o")
  o_sf <- cast_font_sf(o)
  expect_s3_class(o_sf, "sf")
  expect_equal(nrow(o_sf), length(unique(o$contour)))
})

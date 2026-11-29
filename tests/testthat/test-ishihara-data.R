test_that("ishihara_data() creates a plate of n circles", {
  expect_equal(nrow(ishihara_data("8", n = 50)), 50)
})

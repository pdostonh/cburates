test_that("handles errors", {
  expect_error(multiple_dates_currencies(c("UZS"), "2024-11-25", "2024-11-25"))
})

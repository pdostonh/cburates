describe("multiple_dates_currencies", {
  it("finds foreign currencies exchange rates against uzbek soum on a time-frame", {
    expect_equal((multiple_dates_currencies(c("RUB"), "2024-11-25", "2024-11-25")$Rates), 124.91)
  })

  it("handles errors", {
    expect_error(multiple_dates_currencies(c("UZS"), "2024-11-25", "2024-11-25"))
  })
})

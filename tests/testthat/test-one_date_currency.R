describe("one_date_currency", {
  it("finds an foreign currency exchange rate against uzbek soum on a date", {
    expect_equal(one_date_currency("RUB", "2024-11-25"), 124.91)
  })

  it("handles errors", {
    expect_error(one_date_currency(RUB, "2030-11-25"))
  })
})

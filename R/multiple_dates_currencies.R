
multiple_dates_currencies <-function(currencies, start_date, end_date) {

  multiple_rates <- data.frame(
    Currencies = character(),
    Dates = as.Date(character()),
    Rates = numeric()
  )

  for (current_currency in currencies) {

    current_date = as.Date(start_date, "%Y-%m-%d")

    while(current_date <= as.Date(end_date, "%Y-%m-%d")) {

      today_rate = one_date_currency(current_currency, current_date)

      new_row <- data.frame(
        Currencies = current_currency,
        Dates = current_date,
        Rates = today_rate
      )
      multiple_rates <- rbind(multiple_rates, new_row)

      current_date = current_date + 1
    }
  }

  return(multiple_rates)
  #write.csv(multiple_rates, "multiple_rates.csv")
}

#multiple_dates_currencies(c("USD", "EUR"), "2025-03-29", "2025-04-02")

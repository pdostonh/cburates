library(jsonlite)

one_date_currency <- function(currency, date) {
  #currency = "RUB"
  #date = "2024-12-13"
  url = paste0("https://cbu.uz/uz/arkhiv-kursov-valyut/json/", currency, "/", date, "/")

  rates <- fromJSON(url)
  rates <- rates[, c("Ccy", "Rate")]
  rates$Rate <- as.numeric(rates$Rate)

  return(rates$Rate)
}

#one_date_currency("EUR", "2024-05-01")

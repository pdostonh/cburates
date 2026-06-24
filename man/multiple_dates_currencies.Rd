\name{multiple_dates_currencies}

\alias{multiple_dates_currencies}

\title{Get exchange rate for multiple currencies, multiple days}

\description{Returns exchange rate for a specific currency or multiple currencies, given a vector, on a specified day or multiple days as a starting and ending date - all inclusive.}

\usage{multiple_dates_currencies(currencies, start_date, end_date)}

\value{Returns the exchange rate for multiple given days on the given currencies against uzbek so'm.}

\examples{multiple_dates_currencies(c("USD", "EUR"), "2025-03-29", "2025-04-02")}
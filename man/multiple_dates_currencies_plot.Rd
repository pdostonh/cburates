\name{multiple_dates_currencies_plot}

\alias{multiple_dates_currencies_plot}

\title{Makes exchange rate line plot for multiple currencies, multiple days}

\description{Makes exchange rate line plot for a specific currency or multiple currencies, given a vector, on a specified day or multiple days as a starting and ending date - all inclusive.}

\usage{multiple_dates_currencies_plot(currencies, start_date, end_date)}

\value{Makes exchange rate line plot for multiple given days on the given currencies against uzbek so'm with a currencies as a legend, caption, and names for XY lines.}

\arguments{
  \item{currencies}{Vector of three letter character format code of currencies}
  \item{start_date}{String of the date you want the data starting from}
  \item{end_date}{String of the date you want the data end on}
}

\examples{multiple_dates_currencies_plot(c("USD", "EUR", "GBP"), "2025-03-29", "2025-04-03")}
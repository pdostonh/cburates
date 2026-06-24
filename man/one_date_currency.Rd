\name{one_date_currency}

\alias{one_date_currency}

\title{Get exchange rate for a currency, a day}

\description{Returns exchange rate for a specific currency on a specified day.}

\usage{one_date_currency(currency, date)}

\value{Returns the exchange rate for a given day on a given currency against uzbek so'm.}

\arguments{
  \item{currency}{Three letter character format code of currency}
  \item{date}{String of the date you want the data for}
}

\examples{one_date_currency("EUR", "2024-05-01")}
library(ggplot2)

multiple_dates_currencies_plot <- function(currencies, start_date, end_date) {

  rates4plot <- multiple_dates_currencies(currencies, start_date, end_date)

  rates4plot$Dates <- as.Date(rates4plot$Dates,  "%Y-%m-%d")

  ggplot(
    data = rates4plot,
    aes(y = Rates, x = Dates, color = Currencies)
  ) +
    geom_line(linewidth = 1) +
    labs(caption = "Kunlik so'mga nisbatan yuqori ayrim valyutalar kurslari", y = "Kurs", x = "Sana") +
    theme_bw() +
    theme(
      plot.caption = element_text(hjust = 0.5, size = 14, face = "bold")
    )

  #ggsave("visualization.png")
}

#multiple_dates_currencies_plot(c("USD"), "2025-03-29", "2025-04-02")

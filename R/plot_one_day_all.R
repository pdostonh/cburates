library(dplyr)
library(ggplot2)
library(jsonlite)

url = "https://cbu.uz/uz/arkhiv-kursov-valyut/json/all/2026-06-06/"

rates <- fromJSON(url) |>
  filter(Nominal == 1) |>
  select(c(Ccy, Rate))

rates$Rate <- round(as.numeric(rates$Rate))

rates <-rates |>
  filter((50000 > Rate) & (Rate > 5000)) |>
  arrange(desc(Rate))

plot_one_day_all <- function() {

  ggplot(
    data = rates,
    aes(x = Rate, y = reorder(Ccy, Rate), fill = Rate)
  ) +
    geom_col() +
    labs(caption = "Kunlik so'mga nisbatan yuqori ayrim valyutalar kurslari", y = "Valyuta", x = "Kurs") +
    scale_fill_gradient(low="yellow", high="red") +
    theme_bw() +
    theme(
      legend.position = "none",
      #plot.caption.position = "plot",
      plot.caption = element_text(hjust = 0.5, size = 14, face = "bold")
    )

}


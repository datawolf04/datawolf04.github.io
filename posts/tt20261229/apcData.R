library(tidyverse)
library(janitor)

base_url <- 'https://raw.githubusercontent.com/rfordatascience/tidytuesday/main/data/2026/2026-12-29/'

apc <- read_csv(str_glue('{base_url}apc.csv')) |> clean_names()
countries <- read_csv(str_glue('{base_url}countries.csv')) |> clean_names()
oecd <- read_csv(str_glue('{base_url}oecd.csv')) |> clean_names()

save(apc, countries, oecd, file = 'apcData.RData')

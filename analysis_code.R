## -------------------------------------------------------------------------------
# Load required packages
library(tidyverse)
library(janitor)
library(readr)
library(dplyr)
library(ggplot2)
library(lubridate)
library(stringr)
library(knitr)
library(fuzzyjoin)


## -------------------------------------------------------------------------------
team_stats <- read_csv("data/nba_team_statistics_2012-2023.csv") %>% 
  clean_names()

player_stats <- read_csv("data/nba_player_statistics_2019-2023.csv") %>% 
  clean_names()

salaries <- read_csv("data/nba_salaries_2023.csv") %>%
  clean_names()


## -------------------------------------------------------------------------------
player_stats_2023 <- player_stats %>% filter(season == 2023)
team_stats_2023 <- team_stats %>% filter(season == 2023)


## -------------------------------------------------------------------------------
player_data <- stringdist_inner_join(
  player_stats_2023,
  salaries,
  by = "athlete",
  method = "jw",
  max_dist = 0.1,
  distance_col = "dist"
) %>%
  group_by(athlete.x) %>%
  slice_min(order_by = dist, n = 1) %>%
  ungroup() %>%
  rename(athlete = athlete.x)


## -------------------------------------------------------------------------------
player_data <- player_data %>%
  mutate(
    rebounds = defensive_rebounds + offensive_rebounds,
    performance_metric = points + rebounds + assists + steals + blocks - turnovers,
    salary_million = salary / 1e6,
    perf_per_million = performance_metric / salary_million
  )


## -------------------------------------------------------------------------------
player_data <- player_data %>%
  mutate(position_clean = case_when(
    position == "Point Guard" ~ "PG",
    position == "Shooting Guard" ~ "SG",
    position == "Small Forward" ~ "SF",
    position == "Power Forward" ~ "PF",
    position == "Center" ~ "C",
    position == "Guard" ~ "PG",
    position == "Forward" ~ "SF",
    TRUE ~ NA_character_
  ))


## -------------------------------------------------------------------------------
player_data %>%
  arrange(desc(perf_per_million)) %>%
  select(athlete, position, team, salary, performance_metric, perf_per_million) %>%
  head(10) %>%
  kable(caption = "Top 10 NBA Players by Performance per Salary Dollar")


## -------------------------------------------------------------------------------
total_budget <- 139529609
budget_for_starters <- total_budget * 0.6
valid_positions <- c("PG", "SG", "SF", "PF", "C")

top_players_by_position <- player_data %>%
  filter(position_clean %in% valid_positions, !is.na(salary)) %>%
  group_by(position_clean) %>%
  arrange(desc(perf_per_million)) %>%
  slice(1) %>%
  ungroup()


## -------------------------------------------------------------------------------
top_players_by_position %>%
  select(athlete, position_clean, team, salary_million, performance_metric, perf_per_million) %>%
  kable(caption = "Top Player by Position (Mapped & Cleaned)")


## -------------------------------------------------------------------------------
total_starter_salary <- sum(top_players_by_position$salary)
cat("Total salary of selected starting 5: $", format(round(total_starter_salary, 0), big.mark = ","), "\n")
cat("Remaining budget for bench players: $", format(round(total_budget - total_starter_salary, 0), big.mark = ","), "\n")


## -------------------------------------------------------------------------------
top_3_by_position <- player_data %>%
  filter(position_clean %in% valid_positions, !is.na(salary)) %>%
  group_by(position_clean) %>%
  arrange(desc(perf_per_million)) %>%
  slice(1:3) %>%
  ungroup() %>%
  select(athlete, position_clean, team, salary_million, performance_metric, perf_per_million)

top_3_by_position %>%
  kable(caption = "Top 3 Players by Position (Performance per Salary)")

write_csv(top_3_by_position, "out/top_3_players_per_position.csv")


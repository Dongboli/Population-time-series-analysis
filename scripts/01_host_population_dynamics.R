# 01_host_population_dynamics.R
#
#
# Data:
# data/population_timeseries.csv
#
#
# Notes:
# The included dataset is simulated for demonstration purposes and does not
# contain unpublished or confidential research data.

######################################################
# load in packages
required_packages <- c("tidyverse", "broom")

missing_packages <- required_packages[
  !required_packages %in% rownames(installed.packages())
]

library(tidyverse)
library(broom)

# 1. read in data
population_data <- read_csv("data/population_timeseries.csv", show_col_types = FALSE)

# 2.inspect the structure 
glimpse(population_data)
str(population_data)

#  check for missing values in each column
missing_summary <- population_data |>
  summarise(across(everything(), ~ sum(is.na(.x)))) |>
  pivot_longer(
    cols = everything(),
    names_to = "variable",
    values_to = "n_missing"
  )

view(missing_summary )

# 3. check if population densities are non-negative
density_check <- population_data |>
  summarise(
    min_host_density = min(host_density, na.rm = TRUE),
    min_parasitoid_density = min(parasitoid_density, na.rm = TRUE)
  )

view(density_check)

# 4. summarize data
treatment_summary <- population_data |>
  group_by(treatment, generation) |>
  summarise(
    mean_host_density = mean(host_density, na.rm = TRUE),
    se_host_density = sd(host_density, na.rm = TRUE) / sqrt(n()),
    mean_parasitoid_density = mean(parasitoid_density, na.rm = TRUE),
    se_parasitoid_density = sd(parasitoid_density, na.rm = TRUE) / sqrt(n()),
    .groups = "drop"
  )

view(treatment_summary)

# 5. plot data
host_plot <- ggplot(treatment_summary, aes(x = generation, y = mean_host_density)) +
  geom_line() +
  geom_ribbon(
    aes(ymin = mean_host_density - se_host_density,
      ymax = mean_host_density + se_host_density ), alpha = 0.2 ) +
  facet_wrap(~ treatment) +
  labs( x = "Generation",
    y = "Mean host density") +
  theme_classic()

host_plot 

# save as png figure
ggsave(filename = "outputs/figures/host_population_dynamics.png", plot = host_plot, width = 8,height = 5,dpi = 300)

# 6. plot parasitoids 
parasitoid_plot <- ggplot(treatment_summary, aes(x = generation, y = mean_parasitoid_density)) +
  geom_line() +
  geom_ribbon(
    aes( ymin = mean_parasitoid_density - se_parasitoid_density,
      ymax = mean_parasitoid_density + se_parasitoid_density),alpha = 0.2 ) +
  facet_wrap(~ treatment) +
  labs(  x = "Generation",
    y = "Mean parasitoid density") +
  theme_classic()

parasitoid_plot
# save figure
ggsave(filename = "outputs/figures/parasitoid_population_dynamics.png", plot = parasitoid_plot,width = 8, height = 5,dpi = 300)

# 
# 7. Simple autoregressive modelling 
# This section demonstrates how a time-lagged ecological dataset can be
# prepared and analysed. The model is intentionally simple because the aim
# is to show clear data handling and documentation rather than a full
# ecological analysis.

# 7.1 create lagged data
lagged_data <- population_data |>
  arrange(treatment, replicate, generation) |>
  group_by(treatment, replicate) |>
  mutate(
    host_density_lag1 = lag(host_density),
    parasitoid_density_lag1 = lag(parasitoid_density)
  ) |>
  ungroup() |>
  drop_na(host_density_lag1, parasitoid_density_lag1)

# 7.2 fit model
ar_model <- lm(
  log(host_density + 1) ~
    log(host_density_lag1 + 1) +
    log(parasitoid_density_lag1 + 1) +
    temperature_c +
    treatment,
  data = lagged_data
)

# 7.3 get model summary
model_summary <- tidy(ar_model)
write_csv(model_summary, "outputs/tables/simple_autoregressive_model_summary.csv")

# 8. export session information
#
sink("outputs/session_info.txt")
sessionInfo()
sink()

# End of script

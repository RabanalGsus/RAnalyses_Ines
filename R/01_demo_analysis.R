# R + VS Code Research Demo
# -----------------------------------------
# This script demonstrates a compact research workflow in R:
# - simulate data
# - inspect and summarise it
# - plot results
# - fit a simple model
# - save outputs
#
# Suggested use:
# Open this file in VS Code and run it line by line with Ctrl + Enter.
# If httpgd is enabled, plots should appear inside VS Code.

# 1. Load packages -------------------------------------------------------------

required_packages <- c("tidyverse", "here", "broom")

missing_packages <- required_packages[
  !required_packages %in% rownames(installed.packages())
]

if (length(missing_packages) > 0) {
  install.packages(missing_packages)
}

library(tidyverse)
library(here)
library(broom)

# 2. Create project folders ----------------------------------------------------

dir.create(here("data"), showWarnings = FALSE)
dir.create(here("figures"), showWarnings = FALSE)

# 3. Simulate a small experimental dataset ------------------------------------
#
# Imagine a simple reading-time or reaction-time experiment with two conditions:
# - high_attachment
# - low_attachment
#
# This is only a toy dataset, but it mirrors the kind of structure often found
# in psycholinguistics, cognitive science, or experimental research.

set.seed(303)

n_participants <- 30
n_items <- 24

participants <- str_c("P", str_pad(1:n_participants, width = 2, pad = "0"))
items <- str_c("item_", str_pad(1:n_items, width = 2, pad = "0"))

demo_data <- expand_grid(
  participant = participants,
  item = items,
  condition = c("high_attachment", "low_attachment")
) |>
  mutate(
    participant_effect = rnorm(n_participants)[match(participant, participants)] * 80,
    item_effect = rnorm(n_items)[match(item, items)] * 40,
    condition_effect = if_else(condition == "high_attachment", -45, 45),
    reaction_time_ms = 700 + condition_effect + participant_effect + item_effect +
      rnorm(n(), mean = 0, sd = 90),
    accuracy = rbinom(
      n = n(),
      size = 1,
      prob = if_else(condition == "high_attachment", 0.86, 0.78)
    )
  ) |>
  mutate(
    reaction_time_ms = round(reaction_time_ms, 1),
    condition = factor(condition, levels = c("high_attachment", "low_attachment"))
  ) |>
  select(participant, item, condition, reaction_time_ms, accuracy)

# 4. Inspect the data ----------------------------------------------------------

glimpse(demo_data)

summary_table <- demo_data |>
  group_by(condition) |>
  summarise(
    n = n(),
    mean_rt = mean(reaction_time_ms),
    sd_rt = sd(reaction_time_ms),
    mean_accuracy = mean(accuracy),
    .groups = "drop"
  )

print(summary_table)

# 5. Save the simulated data ---------------------------------------------------

write_csv(demo_data, here("data", "demo_experiment_data.csv"))

# 6. Make a plot ---------------------------------------------------------------

condition_plot <- demo_data |>
  group_by(condition, participant) |>
  summarise(mean_rt = mean(reaction_time_ms), .groups = "drop") |>
  ggplot(aes(x = condition, y = mean_rt)) +
  geom_boxplot(width = 0.55, outlier.alpha = 0.3) +
  geom_jitter(width = 0.08, alpha = 0.6) +
  labs(
    title = "Reaction times by condition",
    subtitle = "Toy experimental dataset generated in R",
    x = "Condition",
    y = "Mean reaction time (ms)"
  ) +
  theme_minimal(base_size = 14)

print(condition_plot)

ggsave(
  filename = here("figures", "condition_rt_plot.png"),
  plot = condition_plot,
  width = 8,
  height = 5,
  dpi = 300
)

# 7. Fit a simple model --------------------------------------------------------
#
# This is a deliberately simple model for demo purposes.
# In a real experiment, you might use a mixed-effects model, for example with
# lme4::lmer(), including participant and item as random effects.

rt_model <- lm(reaction_time_ms ~ condition, data = demo_data)

model_results <- tidy(rt_model)

print(summary(rt_model))
print(model_results)

write_csv(model_results, here("data", "model_results.csv"))

# 8. End message ---------------------------------------------------------------

message("Demo complete.")
message("Created:")
message("- data/demo_experiment_data.csv")
message("- data/model_results.csv")
message("- figures/condition_rt_plot.png")

# Load libraries
library(ggplot2)
library(tidyverse)
library(ggrepel)

# Create data
# Create data with specified factor levels for Animacy
animacy_data <- tibble(
  Animacy = factor(rep(c("Human", "Animal", "Vehicle", "Fruit"), 2),
                   levels = c("Human", "Animal", "Vehicle", "Fruit")),
  Group = factor(rep(c("Native Speakers", "LLMs"), each = 4),
                 levels = c("Native Speakers", "LLMs")),
  Mean = c(5.28, 5.14, 4.93, 4.46,
           5.48, 5.60, 5.51, 4.91),
  SD = c(0.94, 1.04, 0.96, 0.96,
         0.85, 0.80, 0.80, 0.80)
)


# Plot
ggplot(animacy_data, aes(x = Animacy, y = Mean, group = Group, color = Group)) +
  geom_line(position = position_dodge(0.4), linewidth = 1) +
  geom_point(position = position_dodge(0.4), size = 3) +
  geom_errorbar(aes(ymin = Mean - SD, ymax = Mean + SD),
                position = position_dodge(0.4), width = 0.2, linewidth = 0.9) +
  geom_text_repel(aes(label = round(Mean, 2)),
                  position = position_dodge(0.4), size = 3.5, show.legend = FALSE) +
  scale_color_manual(values = c("Native Speakers" = "#2C3E50", "LLMs" = "#E67E22")) +
  labs(
    title = "Animacy Effects on Acceptability Ratings (Transitive Sentences)",
    x = "Animacy Type",
    y = "Mean Acceptability Rating",
    color = "Group"
  ) +
  theme_minimal(base_size = 13) +
  theme(
    plot.title = element_text(face = "bold", size = 10, hjust = 0.5),
    legend.position = "top",
    legend.title = element_text(face = "bold")
  )

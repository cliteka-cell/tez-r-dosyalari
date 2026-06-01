# Load libraries
library(ggplot2)
library(tidyverse)
library(ggrepel)

# Transitive sentence order data
transitive_data <- tibble(
  SentenceOrder = factor(rep(c("SOV", "OSV", "SVO", "OVS", "VSO", "VOS"), 2),
                         levels = c("SOV", "OSV", "SVO", "OVS", "VSO", "VOS")),
  Group = factor(rep(c("Native Speakers", "LLMs"), each = 6),
                 levels = c("Native Speakers", "LLMs")),
  Mean = c(6.49, 5.60, 4.97, 4.65, 4.01, 3.99,
           6.79, 5.61, 5.35, 5.15, 4.35, 4.99),
  SD = c(0.36, 0.41, 0.33, 0.47, 0.29, 0.37,
         0.36, 0.25, 0.34, 0.34, 0.34, 0.27)
)


# Plot
ggplot(transitive_data, aes(x = SentenceOrder, y = Mean, group = Group, color = Group)) +
  geom_line(position = position_dodge(0.4), linewidth = 1) +
  geom_point(position = position_dodge(0.4), size = 3) +
  geom_errorbar(aes(ymin = Mean - SD, ymax = Mean + SD),
                position = position_dodge(0.4), width = 0.2, linewidth = 0.9) +
  geom_text_repel(aes(label = round(Mean, 2)),
                  position = position_dodge(0.4), size = 3.5, show.legend = FALSE) +
  scale_color_manual(values = c("Native Speakers" = "#2C3E50", "LLMs" = "#E67E22")) +
  labs(
    title = "Acceptability Ratings by Sentence Order (Transitive Sentences)",
    x = "Sentence Order",
    y = "Mean Acceptability Rating",
    color = "Group"
  ) +
  theme_minimal(base_size = 13) +
  theme(
    plot.title = element_text(face = "bold", size = 10, hjust = 0.5),
    legend.position = "top",
    legend.title = element_text(face = "bold")
  )

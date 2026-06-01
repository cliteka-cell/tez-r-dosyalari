# Load libraries
library(ggplot2)
library(tidyverse)
library(ggrepel)

# Intransitive sentence order data
intransitive_data <- tibble(
  SentenceOrder = rep(c("SV", "VS"), 2),
  Group = factor(rep(c("Native Speakers", "LLMs"), each = 2), levels = c("Native Speakers", "LLMs")),
  Mean = c(5.31, 3.66, 6.73, 4.48),
  SD = c(0.54, 0.58, 0.09, 0.16)
)

# Plot
ggplot(intransitive_data, aes(x = SentenceOrder, y = Mean, group = Group, color = Group)) +
  geom_line(position = position_dodge(0.4), linewidth = 1) +
  geom_point(position = position_dodge(0.4), size = 3) +
  geom_errorbar(aes(ymin = Mean - SD, ymax = Mean + SD),
                position = position_dodge(0.4), width = 0.2, linewidth = 0.9) +
  geom_text_repel(aes(label = round(Mean, 2)),
                  position = position_dodge(0.4), size = 3.5, show.legend = FALSE) +
  scale_color_manual(values = c("Native Speakers" = "#2C3E50", "LLMs" = "#E67E22")) +
  labs(
    title = "Acceptability Ratings by Sentence Order (Intransitive Sentences)",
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

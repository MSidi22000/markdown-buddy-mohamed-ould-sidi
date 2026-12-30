
# AI Assistance Declaration:
# I used ChatGPT (GPT-6) for guidance and code drafting.
# Prompts and key responses are recorded in Appendix.md.
# I verified the code by running it in RStudio and checking
# the output. I am responsible for the final work.

# ==========================================
# Student Performance Analysis
# BDA400 - Assignment 1
# ==========================================

# 1. Load required packages

library(ggplot2)
library(dplyr)

# 2. Create a synthetic student dataset

student_data <- data.frame(
  student_id = 1:10,
  study_hours = c(2, 3, 4, 5, 6, 2, 7, 8, 5, 9),
  attendance = c(70, 75, 80, 85, 90, 65, 95, 98, 82, 100),
  final_score = c(55, 60, 65, 70, 75, 50, 82, 88, 72, 95)
)

# 3. Display the student dataset

print(student_data)

# 4. Calculate summary statistics

student_summary <- student_data %>%
  summarise(
    average_study_hours = mean(study_hours),
    average_attendance = mean(attendance),
    average_final_score = mean(final_score)
  )

# Display the summary

print(student_summary)

# 5. Create a scatter plot

performance_plot <- ggplot(
  student_data,
  aes(x = study_hours, y = final_score)
) +
  geom_point(color = "blue", size = 3) +
  labs(
    title = "Study Hours and Student Performance",
    x = "Study Hours",
    y = "Final Score"
  ) +
  theme_minimal()

# 6. Display the graph

print(performance_plot)

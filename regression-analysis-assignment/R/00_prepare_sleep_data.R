# =============================================================================
# 00_prepare_sleep_data.R
# Dataset 2 (logistic regression): real data from the MPH dissertation
#   "Poor sleep quality among government retirees in Kelantan" (n = 391)
# Reads the raw survey export, keeps only the analysis variables, recodes them
# as in the dissertation, and saves a clean file.
#
# PRIVACY: the raw and clean files are kept in data/private/, which is excluded
# from GitHub (.gitignore). Data are available from the authors on request.
# =============================================================================

library(tidyverse)
library(readxl)
library(here)

raw <- read_excel(here("data", "private", "DATA MPH final (version 1).xlsx"),
                  sheet = "Form responses 1")

# Keep analysis variables only (by column position in the survey export)
dataset2 <- raw %>%
  select(id = 1, age = 2, sex = 3, ethnicity = 4, marital = 5, income = 6,
         education_raw = 7, chronic = 8, smoking = 10,
         depression = 50, anxiety = 51, stress = 52, psqi = 60)

# Recode as in the dissertation
dataset2 <- dataset2 %>%
  mutate(
    # Outcome: poor sleep quality = global PSQI > 5
    poor_sleep = factor(if_else(psqi > 5, "poor", "good"),
                        levels = c("good", "poor")),
    # Education: certificate and below vs diploma and above
    education = factor(
      if_else(education_raw %in% c("Sekolah rendah", "Sekolah Menengah", "Sijil"),
              "certificate and below", "diploma and above"),
      levels = c("certificate and below", "diploma and above")),
    # Presence of chronic illness (non-communicable disease)
    chronic = factor(if_else(chronic == "Ya", "yes", "no"), levels = c("no", "yes")),
    sex = factor(if_else(sex == "Lelaki", "male", "female"), levels = c("female", "male")),
    smoking = factor(if_else(smoking == "Ya", "yes", "no"), levels = c("no", "yes"))
  ) %>%
  select(id, poor_sleep, psqi, age, sex, education, chronic, smoking,
         depression, anxiety, stress)

# Checks against the dissertation: 116 poor sleepers (29.7%), n = 391
count(dataset2, poor_sleep)
count(dataset2, education)
summary(dataset2)

write_csv(dataset2, here("data", "private", "dataset2_sleep.csv"))

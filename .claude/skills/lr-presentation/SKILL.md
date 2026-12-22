---
name: lr-presentation
description: Step 7 of RREAAAPP linear regression. Present the results as gtsummary tables - descriptive table, univariable and multivariable beta with 95% CI and p values, R-squared - plus the final equation and a prediction. Use after lr-assessment.
---

# Presentation

## Do
1. Table 1: descriptive statistics.
2. Table 2: univariable (crude) β, 95% CI, p.
3. Table 3: multivariable (adjusted) β, 95% CI, p, with R² and adjusted R².
4. Merge Tables 2 and 3 side by side.
5. Write the final model equation and one prediction.

## R code
```r
library(gtsummary)

# 1. Descriptive table
data2 %>% select(-codesub) %>%
  tbl_summary(statistic = all_continuous() ~ "{mean} ({sd})")

# 2. Univariable
tbl.uv <- data2 %>% select(-codesub) %>%
  tbl_uvregression(method = lm, y = hba1c)

# 3. Multivariable
tbl.mv <- tbl_regression(mod.final) %>%
  add_glance_source_note(include = c(r.squared, adj.r.squared))

# 4. Merge
tbl_merge(list(tbl.uv, tbl.mv),
          tab_spanner = c("**Univariable**", "**Multivariable**"))

# 5. Prediction for a new person
new <- tibble(fbs = 7, age = 50, ...)   # values for every covariate in mod.final
augment(mod.final, newdata = new)
```

## Write
- Equation: hba1c = β0 + β1(fbs) + β2(age) + ...
- One line per covariate, for example: "For each 1 mmol/l increase in fbs, the mean hba1c increases by β mmol/l (95% CI ..., p ...), adjusted for the other covariates."
- Say whether the assumptions were met and what was done about influential observations.

Next step: `lr-publish`

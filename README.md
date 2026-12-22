# Multiple Linear Regression in R: RREAAAPP Skills

Simple skills and a worked example for **multiple linear regression** of HbA1c, following the **RREAAAPP** workflow from the DrPH Multivariable Analysis course.

| Step | Skill | What it does |
|---|---|---|
| Reason | `lr-reason` | Outcome (hba1c), covariates, aim |
| Read | `lr-read` | Read `datamssm_a.dta` with haven; labels become factors |
| Explore | `lr-explore` | Missing data, outliers, data-entry errors, histograms, box plots, bar charts, correlation |
| Assumptions | `lr-assumptions` | Fixed X, normality, equal variance, independence, linearity, no multicollinearity |
| Analyze | `lr-analyze` | Univariable and multivariable `lm()`, stepAIC selection, `anova()`, no interaction |
| Assessment | `lr-assessment` | R², F test, residual plots, Shapiro-Wilk, Breusch-Pagan, leverage, Cook's distance |
| Presentation | `lr-presentation` | gtsummary tables of β, 95% CI and p values |
| Publish | `lr-publish` | Push to GitHub |

## Files
- `.claude/skills/lr-*/SKILL.md`: the 8 skills
- `analysis/linear_regression.qmd`: worked analysis
- `analysis/linear_regression.html`: rendered report
- `data/datamssm_a.dta`: dataset (4,340 adults; source: course practical)

## Run it
1. Install R packages: `tidyverse`, `haven`, `here`, `gtsummary`, `broom`, `corrplot`, `MASS`, `lmtest`.
2. Open the project folder and render:
   ```
   quarto render analysis/linear_regression.qmd
   ```

## Final model
hba1c ~ fbs + age + crural + waist + msbpr + ldl (n = 4,063, adjusted R² ≈ 0.49)

## References
- Musa, K. I., Arifin, W. N., & Hanis, T. M. (2024). *Data Analysis in Medicine and Health using R*. CRC Press.
- Katz, M. (2011). *Multivariable Analysis: A Practical Guide for Clinicians and Public Health Researchers* (3rd ed.). Cambridge University Press.
- Kamarul Imran, M., & Wan Nor Arifin, W. M. (2021). *Exploring Data Using R*. Penerbit USM.
- Kamarul Imran Musa (2023). *Linear Regression: Lecture Notes and Practicals*. DrPH Multivariable Course.

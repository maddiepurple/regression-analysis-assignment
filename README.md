# Regression Analysis Assignment

> **Markers, start here:** the assignment is in [`regression-analysis-assignment/`](regression-analysis-assignment/). Its README lists the group members, files, models, key findings and the Posit Connect link.
>
> **Published report (Posit Connect Cloud):** <https://01a29bdd-ac17-8c6c-2a0b-b7d3a3dadede.share.connect.posit.cloud/>

| Part | Where |
|---|---|
| Quarto report (Parts A to E) | `regression-analysis-assignment/regression_assignment.qmd` (+ rendered `.html`) |
| R scripts | `regression-analysis-assignment/R/` |
| Raw data | `regression-analysis-assignment/data/` (Dataset 1, simulated; Dataset 2 is real MPH data, kept private, available on request) |
| Data generation documentation | `regression-analysis-assignment/docs/data_generation.md` |
| Evaluation checklist and answer key | `regression-analysis-assignment/EVALUATION.md` |
| RREAAAPP skill with evaluation steps | `.claude/skills/rreaaapp-regression-assignment/SKILL.md` |

**Group members:** Dr. Aidil Hasibuan bin Abd Rahman (24203204), Dr. Amalina binti Anuar (24203205), Dr. Yazreen Najihah binti Mohd Nor (24203206), Dr. Madiihah binti Mohamad Nasriff (24203199)

---

## Supplementary: RREAAAPP skills for multiple linear regression

Simple skills and a worked example for **multiple linear regression** of HbA1c, following the **RREAAAPP** workflow from the DrPH Multivariable Analysis course.

| Step | What it does |
|---|---|
| Reason | Outcome (hba1c), covariates, aim |
| Read | Read `datamssm_a.dta` with haven; labels become factors |
| Explore | Missing data, outliers, data-entry errors, histograms, box plots, bar charts, correlation |
| Assumptions | Fixed X, normality, equal variance, independence, linearity, no multicollinearity |
| Analyze | Univariable and multivariable `lm()`, stepAIC selection, `anova()`, no interaction |
| Assessment | R², F test, residual plots, Shapiro-Wilk, Breusch-Pagan, leverage, Cook's distance |
| Presentation | gtsummary tables of β, 95% CI and p values |
| Publish | Push to GitHub |

### Files
- `.claude/skills/rreaaapp-linear-regression/SKILL.md`: all 8 RREAAAPP steps in one skill
- `EVALUATION.md`: simple steps to check the analysis (re-run, compare with another AI, p values, interpretation) and an answer key
- `analysis/linear_regression.qmd`: worked analysis
- `analysis/linear_regression.html`: rendered report
- `data/datamssm_a.dta`: dataset (4,340 adults; source: course practical)

### Run it
1. Install R packages: `tidyverse`, `haven`, `here`, `gtsummary`, `broom`, `corrplot`, `MASS`, `lmtest`.
2. Open the project folder and render:
   ```
   quarto render analysis/linear_regression.qmd
   ```

### Final model
hba1c ~ fbs + age + crural + waist + msbpr + ldl (n = 4,063, adjusted R² ≈ 0.49)

### References
- Musa, K. I., Arifin, W. N., & Hanis, T. M. (2024). *Data Analysis in Medicine and Health using R*. CRC Press.
- Katz, M. (2011). *Multivariable Analysis: A Practical Guide for Clinicians and Public Health Researchers* (3rd ed.). Cambridge University Press.
- Kamarul Imran, M., & Wan Nor Arifin, W. M. (2021). *Exploring Data Using R*. Penerbit USM.
- Kamarul Imran Musa (2023). *Linear Regression: Lecture Notes and Practicals*. DrPH Multivariable Course.

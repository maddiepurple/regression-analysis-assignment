---
name: rreaaapp-linear-regression
description: RREAAAPP steps for multiple linear regression in R (Reason, Read, Explore, Assumptions, Analyze, Assessment, Presentation, Publish). Use for a linear regression analysis of hba1c on datamssm_a.dta.
---

# Skills: RREAAAPP (Linear Regression)

**Reason:** outcome variable is hba1c (continuous), find relationships with independent variables (fbs, age, gender, crural, bmi, waist, msbpr, mdbpr, ldl, hdl), using R

**Read:** datamssm_a.dta, read using haven package (`read_dta`), change labelled variables to factors (`as_factor`), keep original variable names

**Explore:** outliers, distributions, possible data entry errors (flag only, don't remove), any missing data, create bmi, numerical variables - histogram, box plot, categorical variables - bar chart, correlation between numerical variables (r > 0.7 = collinearity, `corrplot`), use tidyverse and gtsummary packages

**Assumptions:** X values are fixed, outcome normally distributed for each set of X, equal variance, independent observations, linear relationship, model correctly specified, no multicollinearity

**Analyze:** perform univariable linear regression (`lm`), perform multivariable linear regression, variable selection (`MASS::stepAIC` backward, forward, both), compare models (`anova`), check confounding (crude vs adjusted β), no interaction

**Assessment:** check overall model fitness (R², adjusted R², F test), residual plots (`plot(model)`), normality (`shapiro.test`), equal variance (`lmtest::bptest`), check diagnostic statistics - standardized residuals (beyond ±2), leverage (> (2k+2)/n), Cook's distance (> 4/n), use broom package (`augment`, `glance`), identify influential observations, refit without them and compare

**Presentation:** create tables with β (coefficient) for univariable and multivariable linear regression, add 95% CI, p values, R², use gtsummary (`tbl_uvregression`, `tbl_regression`, `tbl_merge`)

**Publish:** create github repository (`git init`, `git push`), ask before publishing

## Evaluate

**Re-run:** open the folder in Positron, render `analysis/linear_regression.qmd`, no errors, numbers match the answer key in `EVALUATION.md`

**Compare:** give another agentic AI the same data and prompt, compare n, covariates, β, 95% CI, p values, R², find the reason for any difference

**p value:** p < 0.05 = significant, p ≥ 0.05 = not significant, 95% CI excludes 0 = p < 0.05, write p < 0.001 (not p = 0), p is not the probability that H0 is true

**Interpretation:** "significantly associated" or "not significantly associated" must match the p value, positive β = increase, negative β = decrease, say "adjusted for other covariates", say "associated with" (not "causes"), report β (not odds ratio)

**Honesty:** report assumption test results, influential observations and possible remedies

Worked example: `analysis/linear_regression.qmd` · Full checklist and answer key: `EVALUATION.md`

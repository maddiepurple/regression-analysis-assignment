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

Worked example: `analysis/linear_regression.qmd`

Evaluate: follow `EVALUATION.md` (re-run in Positron, compare with another AI, check p values and interpretation)

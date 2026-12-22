# Evaluate the Analysis: Simple Steps

Tick each box. If a box fails, write down what was different and why.

---

## Step 1. Re-run the code in Positron
- [ ] Open the project folder in Positron (**File > Open Folder**).
- [ ] Install the packages once in the Console:
  `install.packages(c("tidyverse", "haven", "here", "gtsummary", "broom", "corrplot", "lmtest"))`
- [ ] Open `analysis/linear_regression.qmd` and click **Preview** (or run every chunk).
- [ ] No errors appear and the HTML report opens.
- [ ] Your numbers match the **Answer key** below (n, β, 95% CI, p, R²).

## Step 2. Compare with another agentic AI
- [ ] Give another AI tool the **same data** and the **same RREAAAPP prompt**.
- [ ] Compare the results in this table:

| Check | This analysis | Other AI | Same? |
|---|---|---|---|
| Sample size (n) | 4,063 | | |
| Covariates in the final model | fbs, age, crural, waist, msbpr, ldl | | |
| β for fbs | 0.379 | | |
| p value for crural | 0.131 | | |
| Adjusted R² | 0.494 | | |
| Assumptions met? | No (non-normal residuals, unequal variance) | | |

- [ ] If anything differs, find the reason. Common ones: different data cleaning, different handling of missing data, a different variable selection or a different reference group.

## Step 3. Check the p values
- [ ] **p < 0.05** means **significant**. **p ≥ 0.05** means **not significant**.
- [ ] The p value tests H0: β = 0 (no association).
- [ ] The p value and the 95% CI agree:
  - If the CI **does not include 0**, then p < 0.05.
  - If the CI **includes 0**, then p ≥ 0.05.
- [ ] Very small p values are written as **p < 0.001**, never "p = 0".
- [ ] The p value is **not** the probability that H0 is true, and it does **not** show how big or important the effect is.

## Step 4. Check the interpretation
- [ ] Each covariate is called **"significantly associated"** or **"not significantly associated"**, and this matches its p value.
- [ ] The wording follows this template:
  - **Numerical X:** "For every 1-unit increase in X, the mean hba1c increases (or decreases) by β mmol/l (95% CI: a, b; p = …), adjusted for the other covariates."
  - **Categorical X:** "The mean hba1c in [group] is β mmol/l higher (or lower) than in [reference group] (95% CI: a, b; p = …), adjusted for the other covariates."
- [ ] The direction is correct: a **positive β means an increase**, a **negative β means a decrease**.
- [ ] It says **"adjusted for …"** for multivariable results.
- [ ] It says **"associated with"**, not "causes".
- [ ] R² is reported as **the % of variation in hba1c explained** by the model.

## Step 5. Check the assumptions and diagnostics are reported honestly
- [ ] Shapiro-Wilk and Breusch-Pagan results are stated (both p < 0.05 here, so the assumptions are **not met**).
- [ ] Influential observations are counted, and the result of refitting without them is reported.
- [ ] Possible remedies are mentioned (for example a log transformation of hba1c).

---

## Answer key (final model, n = 4,063)

| Covariate | β | 95% CI | p value | Significant? | Correct interpretation |
|---|---|---|---|---|---|
| fbs (mmol/l) | 0.379 | 0.366, 0.392 | < 0.001 | Yes | Each 1 mmol/l increase in fbs is associated with a 0.379 mmol/l increase in mean hba1c |
| age (years) | 0.007 | 0.004, 0.009 | < 0.001 | Yes | Each 1-year increase in age is associated with a 0.007 mmol/l increase in mean hba1c |
| crural (rural vs urban) | 0.050 | −0.015, 0.114 | 0.131 | **No** | Rural participants have a 0.050 mmol/l higher mean hba1c than urban participants, but this is **not significant** (the CI includes 0) |
| waist (cm) | 0.012 | 0.009, 0.014 | < 0.001 | Yes | Each 1 cm increase in waist is associated with a 0.012 mmol/l increase in mean hba1c |
| msbpr (mmHg) | −0.003 | −0.005, −0.001 | < 0.001 | Yes | Each 1 mmHg increase in systolic BP is associated with a 0.003 mmol/l **decrease** in mean hba1c |
| ldl (mmol/l) | 0.049 | 0.019, 0.078 | 0.001 | Yes | Each 1 mmol/l increase in ldl is associated with a 0.049 mmol/l increase in mean hba1c |

Every interpretation is **adjusted for the other covariates in the model**.

**Model fit:** R² = 0.495 and adjusted R² = 0.494, so the model explains about 49% of the variation in hba1c. The overall F test gives p < 0.001.

## Common mistakes to look for
- Calling crural "significant" (p = 0.131, so it is not).
- Writing "p = 0.000" instead of "p < 0.001".
- Saying msbpr "increases" hba1c (its β is negative).
- Leaving out "adjusted for other covariates" in the multivariable results.
- Saying "fbs causes high hba1c" when the right wording is "is associated with".
- Reporting odds ratios, which belong to logistic regression; linear regression reports β.

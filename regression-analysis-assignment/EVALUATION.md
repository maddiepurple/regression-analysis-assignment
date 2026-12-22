# Evaluate the Assignment: Simple Steps

Tick each box. If a box fails, write down what was different and why.

**Answer key source:** this answer key comes from the published report (`regression_assignment.html`, the same as the Posit link in the README).

---

## Step 1. Re-run the code in Positron
- [ ] Open the `regression-analysis-assignment` folder in Positron (**File > Open Folder**).
- [ ] Install the packages once in the Console:
  `install.packages(c("tidyverse", "here", "gtsummary", "broom", "corrplot", "lmtest", "car", "performance", "patchwork", "plotly", "knitr", "readxl"))`
- [ ] **Linear part (anyone can do this):** run `R/01_generate_data.R`, then `R/02_linear_analysis.R`. No errors appear.
- [ ] **Logistic part (group members only):** put the private data file in `data/private/` (it's not on GitHub; data are available on request). Run `R/00_prepare_sleep_data.R`, then `R/03_logistic_analysis.R`.
- [ ] **Whole report (needs the private file):** open `regression_assignment.qmd` and click **Preview**. The HTML report opens without errors.
- [ ] Your numbers match the **Answer key** below (n, β or OR, 95% CI, p, R² or pseudo-R²).

## Step 2. Compare with another agentic AI
- [ ] Give another AI tool the **same data** and the **same model formulas**.
- [ ] Compare the results in this table:

| Check | This analysis | Other AI | Same? |
|---|---|---|---|
| Linear: n | 400 | | |
| Linear Model 2: interaction β (activity × obese) | 1.71, p < 0.001 | | |
| Linear: preferred model | Model 2 (partial F test p < 0.001) | | |
| Linear Model 2: adjusted R² | 0.507 | | |
| Linear Model 2: activity slope, obese (95% CI) | 4.70 (3.95, 5.44) | | |
| Linear Model 2: obese minus not obese at mean activity 5.06 (95% CI) | −2.21 (−3.98, −0.44) | | |
| Logistic: n | 391 (116 poor sleepers, 29.7%) | | |
| Logistic Model 1: anxiety OR | 1.46 (1.24, 1.74) | | |
| Logistic Model 1: stress OR | 1.24 (1.05, 1.47) | | |
| Logistic Model 2: interaction (anxiety × chronic) OR | 0.82, p = 0.218 | | |
| Logistic Model 1: AUC (95% CI) | 0.753 (0.696, 0.809) | | |
| Logistic Model 1: Hosmer-Lemeshow p (10 groups) | 0.103 | | |
| Logistic: preferred model | Model 1 (LR test p = 0.20) | | |

- [ ] If anything differs, find the reason. Common ones: a different reference group, a different PSQI cut-off (poor sleep is PSQI > 5), Wald vs profile-likelihood CIs, or a different random seed for Dataset 1 (it must be `set.seed(2024)`).

## Step 3. Check the p values
- [ ] **p < 0.05** means **significant**. **p ≥ 0.05** means **not significant**.
- [ ] The p value tests H0: no association (β = 0, or OR = 1).
- [ ] The p value and the 95% CI agree:
  - **Linear (β):** if the CI **does not include 0**, then p < 0.05. If it **includes 0**, p ≥ 0.05.
  - **Logistic (OR):** if the CI **does not include 1**, then p < 0.05. If it **includes 1**, p ≥ 0.05.
- [ ] Very small p values are written as **p < 0.001**, never "p = 0".
- [ ] The p value is **not** the probability that H0 is true, and it does **not** show how big or important the effect is.

## Step 4. Check the interpretation
- [ ] Each covariate is called **"significantly associated"** or **"not significantly associated"**, and this matches its p value.
- [ ] The wording follows these templates:
  - **Linear, numerical X:** "For every 1-unit increase in X, mean QOL increases (or decreases) by β points (95% CI: a, b; p = …), adjusted for the other covariates."
  - **Logistic, numerical X:** "For every 1-point increase in X, the odds of poor sleep are OR times higher (or lower) (95% CI: a, b; p = …), adjusted for the other covariates."
  - **Categorical X:** compare with the **reference group** (not obese; certificate and below; no chronic illness).
- [ ] The direction is correct: **β > 0 or OR > 1 means higher**; **β < 0 or OR < 1 means lower**.
- [ ] **Interaction terms** are read correctly:
  - Linear: with an interaction, the activity slope is 2.98 for non-obese and 2.98 + 1.71 = 4.70 for obese workers. The obesity β (−10.87) is the gap **at activity 0 only**.
  - Logistic: the interaction is **not significant**, so the study **did not detect** a difference in the anxiety effect by chronic illness (not "there is no difference": the CI 0.58 to 1.11 allows modest differences). Main effects are interpreted from **Model 1**.
- [ ] It says **"adjusted for …"** and **"associated with"**, not "causes" (Dataset 2 is cross-sectional).
- [ ] R² is the **% of variation in QOL explained**; pseudo-R² is **not** a % of variance explained and is described as modest.

## Step 5. Check the diagnostics are reported honestly
- [ ] **Linear:** partial F test of squared terms p = 0.165 (linearity), Shapiro-Wilk p = 0.277, Breusch-Pagan p = 0.853, Durbin-Watson = 2.00. No clear departures from the assumptions (not "all assumptions met").
- [ ] **Linear Model 1:** overall tests acceptable (squared terms p = 0.499, Shapiro-Wilk p = 0.349, Breusch-Pagan p = 0.658), but residuals trend with activity within each obesity group (r = 0.26 obese, −0.13 not obese), the sign of the omitted interaction.
- [ ] Every table and figure has a caption; no raw printed output.
- [ ] **Logistic:** Box-Tidwell terms all p > 0.05 (linearity in the logit met); independence by design; Model 1 VIFs all < 3, but the DASS-21 subscales correlate up to r = 0.83 (moderate collinearity). In Model 2, anxiety keeps a VIF of 5.4 even after centring.
- [ ] **Influence:** Cook's distance, DFBETAS and leverage are counted for both models, and the refit without Cook's-flagged points is reported:
  - Linear: the interaction β moves only from 1.71 to 1.64 (**robust**).
  - Logistic: the anxiety OR (Model 2) moves from 1.69 to 3.53 (**direction stable, size uncertain**). The points were kept.
- [ ] Remedial measures are suggested.
- [ ] **Privacy:** no individual rows of Dataset 2 are shown in the report.

---

## Answer key: linear regression of QOL (Dataset 1, n = 400)

| Term | Model 1 β (95% CI) | p | Model 2 β (95% CI) | p | Significant in Model 2? |
|---|---|---|---|---|---|
| Years working | −0.21 (−0.28, −0.15) | < 0.001 | −0.21 (−0.27, −0.15) | < 0.001 | Yes |
| Physical activity | 3.53 (3.10, 3.96) | < 0.001 | 2.98 (2.48, 3.49) | < 0.001 | Yes |
| Obese (vs not obese) | −2.98 (−4.73, −1.23) | < 0.001 | −10.87 (−15.36, −6.38) | < 0.001 | Yes |
| Activity × obese | – | – | 1.71 (0.81, 2.61) | < 0.001 | Yes |
| R² / adjusted R² | 0.495 / 0.491 | | 0.512 / 0.507 | | |
| F statistic | 129.3, p < 0.001 | | 103.6, p < 0.001 | | |

**Model comparison:** partial F = 13.97, p < 0.001, so **Model 2 is preferred**.

**Obesity difference at a realistic activity score:** at the mean activity score (5.06), obese workers have 2.21 points lower mean QOL (95% CI 0.44 to 3.98 lower). The coefficient −10.87 is the gap at activity 0, an extrapolation (no non-obese worker scored below 0.9).

**Robustness of the interaction:** HC3 robust 95% CI 0.78 to 2.65; without the 17 Cook's distance flags, 1.64 (0.72 to 2.56). The true simulated value, 1.5, lies inside the main 95% CI (0.81 to 2.61).

**Correct interpretation:** each extra year of work is associated with a 0.21-point lower mean QOL, adjusted for the other covariates. Physical activity is significantly more beneficial for obese workers (4.70, 95% CI 3.95 to 5.44, vs 2.98, 95% CI 2.48 to 3.49, QOL points per activity point).

## Answer key: logistic regression of poor sleep quality (Dataset 2, n = 391)

| Term | Model 1 OR (95% CI) | p | Significant? | Model 2 OR (95% CI) | p |
|---|---|---|---|---|---|
| Age (years) | 0.98 (0.94, 1.02) | 0.333 | **No** | 0.98 (0.94, 1.02) | 0.326 |
| Diploma and above (vs certificate and below) | 0.80 (0.47, 1.38) | 0.415 | **No** | 0.79 (0.47, 1.36) | 0.391 |
| Chronic illness (yes vs no) | 0.97 (0.58, 1.64) | 0.909 | **No** | 1.30 (0.66, 2.69) | 0.458 |
| Depression score | 0.85 (0.70, 1.01) | 0.076 | **No** | 0.85 (0.70, 1.01) | 0.077 |
| Anxiety score | 1.46 (1.24, 1.74) | < 0.001 | Yes | 1.69 (1.28, 2.36) | < 0.001 |
| Stress score | 1.24 (1.05, 1.47) | 0.013 | Yes | 1.24 (1.05, 1.47) | 0.012 |
| Anxiety × chronic illness | – | – | – | 0.82 (0.58, 1.11) | 0.218 (**No**) |
| AIC | 417.9 | | | 418.2 | |
| Pseudo-R² (McFadden / Nagelkerke) | 0.151 / 0.238 | | | 0.154 / 0.243 | |

**Model comparison:** LR test χ² = 1.65, df = 1, p = 0.200, and AIC is lower for Model 1, so **Model 1 is preferred**.

**Fit and discrimination:** Model 1 Hosmer-Lemeshow χ² = 13.28, df = 8, p = 0.103 (no evidence of poor fit); AUC = 0.753 (95% CI 0.696 to 0.809), acceptable discrimination. Model 2: HL p = 0.025 (but 0.02 to 0.35 depending on the number of groups), AUC = 0.761 (0.705 to 0.817).

**Correct interpretation (Model 1):** each 1-point increase in the anxiety score is associated with 46% higher odds of poor sleep quality, and each 1-point increase in the stress score with 24% higher odds, adjusted for the other covariates. Depression, age, education and chronic illness are not significantly associated with poor sleep quality.

## Common mistakes to look for
- Reading the obesity β in linear Model 2 (−10.87) as the gap for **all** workers. It applies only at activity 0, because of the interaction. Activity 0 is also outside the non-obese data, so report the gap at the mean activity score instead (−2.21).
- Calling depression "significant" (p = 0.076) or saying it **protects** against poor sleep. Its OR < 1 comes from collinearity with stress.
- Calling the anxiety × chronic illness interaction significant (p = 0.218), or interpreting Model 2 main effects as the final result.
- Concluding the anxiety effect is "the same" or "does not differ" by chronic illness. A non-significant interaction means no difference was detected, not that there is none.
- Reading anxiety's Model 2 OR (1.69) as the effect for **everyone**. With the interaction in the model, it is the effect in retirees **without** chronic illness.
- Writing "p = 0.000" instead of "p < 0.001".
- Reporting β for the logistic model without converting it to OR, or reporting OR for the linear model.
- Saying anxiety "causes" poor sleep. The data are cross-sectional, so the right wording is "is associated with".
- Calling pseudo-R² "the % of variation explained".
- Calling AUC 0.75 "excellent" (0.7 to 0.8 is acceptable), or reading Hosmer-Lemeshow p < 0.05 as good fit (it means poor fit).

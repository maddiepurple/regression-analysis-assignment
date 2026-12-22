# Implementation Plan: Linear Regression Skills (RREAAAPP)

> Status: **Built** (skills, analysis and README done; rendered OK). Publishing is waiting for your confirmation.
> Final model: hba1c ~ fbs + age + crural + waist + msbpr + ldl (mdbpr dropped, r = 0.72 with msbpr).

## Goal
Write 8 short Claude skills (one per RREAAAPP step) and one worked Quarto analysis that follows them. The analysis is a multiple linear regression of **hba1c** on `datamssm_a.dta`, in R. Content comes only from the course lecture notes, practicals and listed references.

## Decisions (from Q&A)
| Topic | Decision |
|---|---|
| Deliverable | 8 SKILL.md files + `analysis/linear_regression.qmd` |
| Outcome | `hba1c` (mmol/l), continuous |
| Candidate covariates | fbs, age, gender, crural, bmi (continuous), waist, msbpr, mdbpr, ldl, hdl |
| Left out | mogtt1h, mogtt2h (about 600 missing each and collinear with fbs); weight, height, hip (used to build bmi or r > 0.7); totchol, ftrigliz, smoking, hpt, dmdx |
| Variable names | Keep the original names; convert Stata labels with `as_factor()` |
| Data cleaning | **Flag** implausible values (practical's thresholds), don't remove them |
| Missing data | Complete-case analysis (`drop_na()` on the model variables) |
| Interaction | **None** |
| Residual tests | `shapiro.test()` (normality), `lmtest::bptest()` (equal variance), plus plots |
| Influential obs. | Identify with broom `augment()`, refit without them, compare β |
| Tables | gtsummary: `tbl_summary`, `tbl_uvregression`, `tbl_regression`, `tbl_merge` |
| Publish | **Public** GitHub repo, **data included** |

## Folder layout
```
CA logistic linear regression/
├── AGENTS.md
├── implementation.md
├── README.md
├── .gitignore
├── .claude/skills/
│   ├── lr-reason/SKILL.md
│   ├── lr-read/SKILL.md
│   ├── lr-explore/SKILL.md
│   ├── lr-assumptions/SKILL.md
│   ├── lr-analyze/SKILL.md
│   ├── lr-assessment/SKILL.md
│   ├── lr-presentation/SKILL.md
│   └── lr-publish/SKILL.md
├── analysis/linear_regression.qmd
└── data/datamssm_a.dta   (plus the .csv)
```
Lecture files (`Linear_Reg_*.html/.pdf`) stay where they are and are **not** pushed to GitHub (copyright). They're listed in `.gitignore`.

Each SKILL.md is under about 60 lines: frontmatter (`name`, `description`), then **Do**, **R code** (short chunks) and **Check / interpret**.

---

## Skill content

### 1. lr-reason
- Outcome: hba1c, continuous, so linear regression (normal given the covariates)
- Aim: find the relationship between hba1c and the independent variables, using R
- List the 10 candidate covariates and their type (numerical or categorical)

### 2. lr-read
```r
library(tidyverse); library(haven); library(here)
data1 <- read_dta(here("data", "datamssm_a.dta"), .name_repair = "unique")
glimpse(data1)
data1 <- data1 %>% mutate(across(where(is.labelled), as_factor))
```

### 3. lr-explore (tidyverse + gtsummary)
- `summary(data1)`; `tbl_summary(select(data1, -codesub), statistic = all_continuous() ~ "{mean} ({sd})")`
- Missing data: `colSums(is.na(data1))`
- Create `bmi = weight / height^2`
- Numerical: `geom_histogram()` and `geom_boxplot()` for hba1c and each numerical covariate
- Categorical: `geom_bar()` for gender and crural
- **Flag** possible data-entry errors (no removal), using the practical's thresholds: hba1c ≤ 2.5, ldl ≤ 0.5, mdbpr < 40, plus implausible bmi. Show them with `filter()`.
- Correlation of the numerical covariates, `cor(use = "complete.obs")` with `corrplot()`; flag r > 0.7
- Make the analysis dataset: `data2 <- data1 %>% select(hba1c, <covariates>) %>% drop_na()`

### 4. lr-assumptions (lecture wording)
1. X values are fixed (non-random)
2. For each set of X values, Y is normally distributed
3. Equal variance of Y across X (homoscedasticity)
4. Y values are independent
5. Linear relationship; the model is correctly specified
6. No multicollinearity (r ≤ 0.7 between covariates)

The skill says when each one is checked (most in Assessment).

### 5. lr-analyze
- Constant-only model: `lm(hba1c ~ 1, data = data2)`
- Univariable: one `lm()` per covariate, `tidy(conf.int = TRUE)`
- Multivariable (full): `lm(hba1c ~ fbs + age + gender + crural + bmi + waist + msbpr + mdbpr + ldl + hdl)`
- Variable selection: `MASS::stepAIC()` backward, forward and both. Then decide the final model with judgement (the practical's warning).
- Compare the full and reduced models: `anova(reduced, full)`
- Confounding check: compare the univariable β with the adjusted β
- No interaction terms

### 6. lr-assessment (broom)
- Overall fit: `glance()` gives R², adjusted R², F statistic, p
- `plot(model)`: residuals vs fitted, Q-Q, scale-location, residuals vs leverage
- Residuals vs each numerical covariate (`augment()` with `geom_point()` and `geom_smooth()`)
- `shapiro.test(residuals(model))`; `lmtest::bptest(model)`
- Influence with `augment()`:
  - `.std.resid` > 2 or < −2
  - `.hat` > (2k + 2)/n
  - `.cooksd` > 4/n
- List the influential observations, refit without them, compare the β table
- Remedial note (lecture): transformation or `MASS::boxcox()` if the assumptions are violated

### 7. lr-presentation (gtsummary)
- Table 1: `tbl_summary()` descriptive statistics
- Table 2: `tbl_uvregression(method = lm, y = hba1c)` gives crude β, 95% CI, p
- Table 3: `tbl_regression(final_model)` gives adjusted β, 95% CI, p, with `add_glance_source_note()` for R² and adjusted R²
- `tbl_merge()` puts Tables 2 and 3 side by side
- Write the final equation and interpret each β in one line; give one prediction example with `augment(newdata = ...)`

### 8. lr-publish
```bash
git init
git add .
git commit -m "Linear regression RREAAAPP skills and analysis"
gh repo create <repo-name> --public --source . --push
```
Ask the user before `gh repo create`.

---

## Execution order (after approval)
1. Create the folders; copy the data into `data/`
2. Write the 8 SKILL.md files
3. Write `analysis/linear_regression.qmd`
4. Render with Quarto (R 4.5.1 is installed) and fix any errors. Install missing packages (gtsummary, corrplot, lmtest, broom.helpers) only with your OK.
5. Write README.md and .gitignore
6. Ask for confirmation, then create the public GitHub repo and push

## Still to confirm
- GitHub repository name

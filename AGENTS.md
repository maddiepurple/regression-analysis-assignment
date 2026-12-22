# AGENTS.md

## Project
Build simple, easy-to-read skills for **multiple linear regression in R**, following the **RREAAAPP** workflow:

| Step | Skill | Purpose |
|------|-------|---------|
| R | Reason | State the outcome, covariates and aim |
| R | Read | Read `datamssm_a.dta` with `haven`, tidy names and labels |
| E | Explore | Missing data, outliers, data-entry errors, distributions, correlations |
| A | Assumptions | State the linear regression assumptions from the lecture |
| A | Analyze | Univariable then multivariable `lm()`, variable selection, no interaction |
| A | Assessment | Model fit, residual checks, outliers, leverage, influence |
| P | Presentation | Tables of coefficients with 95% CI and p values |
| P | Publish | Push the project to a GitHub repository |

## Source materials (use ONLY these)
- `Linear_Reg_Lect_2023.html` / `.pdf`: lecture notes (Kamarul Imran Musa, 2023)
- `Linear_Regression_Practicals2023.html`: practical code
- `datamssm_a.dta` / `datamssm_a.csv`: dataset
- Course references: Musa, Arifin & Hanis (2024); Katz (2011); Kamarul Imran & Wan Nor Arifin (2021); drkim.quarto.pub regression pages

Don't bring in methods, tests, cut-offs or packages that these materials don't use.

## Rules for agents
1. **Keep it simple.** Write short R commands, one idea per chunk, and use the same style as the practicals (`%>%`, `lm()`, `tidy()`, `augment()`).
2. **Packages allowed:** tidyverse, haven, here, gtsummary, broom, corrplot, MASS (call it as `MASS::stepAIC`, never with `library(MASS)`), lmtest, knitr. Don't add others unless the user agrees.
3. **Cut-offs come from the lecture and practicals:**
   - Standardized residuals: beyond ±2
   - Leverage: > (2k + 2)/n
   - Cook's distance: > 4/n (or close to 1)
   - Correlation between covariates: > 0.7 means a collinearity concern
   - Model comparison: `anova()` on the same complete-case data, p < 0.05
4. **Interpretation:** each β is the change in mean outcome per one-unit change in X (or vs the reference group), holding the other covariates constant.
5. **Don't run, commit or publish** until the user approves `implementation.md`.
6. Before you publish to GitHub, ask the user (it's outward-facing).

## Agreed decisions
- Outcome: `hba1c`. Covariates: fbs, age, gender, crural, bmi (continuous), waist, msbpr, mdbpr, ldl, hdl
- Keep the original variable names; convert labels with `as_factor()`
- Flag implausible values, don't remove them; complete-case analysis
- No interaction terms
- Residual tests: `shapiro.test()`, `lmtest::bptest()`
- Influential observations: identify, refit without them, compare
- Tables: gtsummary
- Publish: public GitHub repo with the data; lecture files are not pushed

## Files
- `AGENTS.md`: this guide
- `implementation.md`: the plan
- `EVALUATION.md`: evaluation checklist and answer key
- `.claude/skills/rreaaapp-linear-regression/SKILL.md`: one skill with all 8 RREAAAPP steps (one line each, like the logistic example)
- `analysis/linear_regression.qmd`: the worked analysis

---
name: rreaaapp-regression-assignment
description: RREAAAPP steps for Prof Kim's regression assignment in R - linear regression of QOL (simulated Dataset 1) and logistic regression of poor sleep quality (private MPH Dataset 2), each with and without an interaction, plus evaluation steps. Use when working on, re-running or checking regression-analysis-assignment/.
---

# Skills: RREAAAPP (Regression Assignment: Linear + Logistic with Interaction)

**Reason:** linear - outcome qol (0-100, continuous), covariates years_working, phys_activity, obesity, interaction phys_activity × obesity; logistic - outcome poor_sleep (PSQI > 5 = poor), covariates age, education, chronic, depression, anxiety, stress (DASS-21), interaction anxiety × chronic; Model 1 = main effects, Model 2 = Model 1 + interaction, using R

**Read:** Dataset 1 - simulate with `R/01_generate_data.R` (`set.seed(2024)`, n = 400), read `data/dataset1_linear.csv`; Dataset 2 - real, private data in `data/private/` (git-ignored, never push or publish), clean with `R/00_prepare_sleep_data.R` (`readxl`), set factor reference groups (not obese, good sleep, certificate and below, no chronic illness)

**Explore:** mean, SD, median, IQR, n (%) (`tbl_summary`), histograms, box plots by group, scatter plots, bar plots, correlation matrix (`corrplot`, r > 0.7 = collinearity concern), show grouped results only for Dataset 2 (no individual rows)

**Assumptions:** linear - linearity, normality of residuals, equal variance, independence; logistic - linearity in the logit, independence, no multicollinearity

**Analyze:** linear `lm()` Model 1 and Model 2, compare with `anova()` (partial F test); logistic `glm(family = binomial)` Model 1 and Model 2, compare with `anova(test = "Chisq")` (LR test) and AIC, pseudo-R² (`performance::r2_mcfadden`, `r2_nagelkerke`), Hosmer-Lemeshow (`performance::performance_hosmer`, p ≥ 0.05 = adequate fit) and AUC with 95% CI (0.7-0.8 acceptable, 0.8-0.9 excellent)

**Assessment:** linear - `plot(model)`, residuals vs covariates, linearity partial F test of squared terms (`anova`), `shapiro.test`, `lmtest::bptest`, `lmtest::dwtest`; logistic - Box-Tidwell (x·log(x), +1 for zeros), empirical logit plot, VIF (`car::vif`, > 5 concern, > 10 serious, centre to reduce structural collinearity); both - Cook's distance (> 4/n), |DFBETAS| (> 2/√n), leverage (> 2(k+1)/n), refit without Cook's-flagged points, compare, suggest remedial measures

**Presentation:** gtsummary tables (`tbl_regression`, `add_glance_table`, `tbl_merge`) - linear: β, SE, 95% CI, p, R², adjusted R², F; logistic: log-odds, SE, OR, 95% CI, p, AIC, pseudo-R²; group-specific slopes with 95% CI (`vcov`), interaction plots of predicted QOL vs activity by obesity and predicted probability of poor sleep vs anxiety by chronic illness (`ggplot2`, `plotly`); captions and labels on every chunk, table and figure

**Publish:** render `regression_assignment.qmd`, ask before pushing to GitHub (regression-analysis-assignment), publish the pre-rendered HTML to Posit Connect Cloud (static manifest, `rsconnect::writeManifest`), set visibility to Public, link GitHub and Posit in the report and README

## Evaluate

**Re-run:** open `regression-analysis-assignment/` in Positron, run `R/01` then `R/02` (anyone), `R/00` then `R/03` (group members, needs the private file), render the .qmd, no errors, numbers match the answer key in `regression-analysis-assignment/EVALUATION.md`

**Compare:** give another agentic AI the same data and model formulas, compare n, β / OR, 95% CI, p values, R² / pseudo-R², preferred model, find the reason for any difference (reference group, PSQI cut-off, seed, Wald vs profile CI)

**p value:** p < 0.05 = significant, p ≥ 0.05 = not significant, β: 95% CI excludes 0 = p < 0.05, OR: 95% CI excludes 1 = p < 0.05, write p < 0.001 (not p = 0), p is not the probability that H0 is true

**Interpretation:** "significantly associated" or "not significantly associated" must match the p value, β > 0 or OR > 1 = higher, β < 0 or OR < 1 = lower, say "adjusted for other covariates", say "associated with" (not "causes"), linear reports β, logistic reports OR, read interactions correctly (main effect = effect in the reference group only; non-significant interaction = "no difference detected", not "no difference"; interpret Model 1)

**Honesty:** report assumption test results, collinearity, influential observations, the refit without them and possible remedies; keep Dataset 2 private

Worked example: `regression-analysis-assignment/regression_assignment.qmd` · Full checklist and answer key: `regression-analysis-assignment/EVALUATION.md`

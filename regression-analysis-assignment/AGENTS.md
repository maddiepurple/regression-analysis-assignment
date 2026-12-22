# AGENTS.md: Regression Analysis Assignment

These rules apply to this folder only. They **override** the root `AGENTS.md`, which is for the hba1c project.

## Task
Prof Kim's Statistical Analysis Assignment: two simulated datasets (400 rows each), linear and logistic regression, each without (Model 1) and with (Model 2) the `phys_activity:obesity` interaction. EDA, model checking, influence analysis and interpretation, delivered in a Quarto report.

## Group members
- Dr. Aidil Hasibuan bin Abd Rahman (24203204)
- Dr. Amalina binti Anuar (24203205)
- Dr. Yazreen Najihah binti Mohd Nor (24203206)
- Dr. Madiihah binti Mohamad Nasriff (24203199)

## Rules
1. Follow the assignment document part by part (A to E). Section headers in the report match the parts.
2. Data are simulated with `set.seed(2024)` in `R/01_generate_data.R`. Don't change the seed or parameters without updating `docs/data_generation.md`.
3. Packages: tidyverse, gtsummary, broom, corrplot, lmtest, car, performance, plotly, patchwork, knitr, rsconnect.
4. Every Quarto chunk has a `#| label:`, every figure has a `fig-cap` and every table has a `tbl-cap`.
5. Interpretation: say "significantly associated" only when p < 0.05; linear regression reports β, logistic regression reports OR (and log-odds).
6. Cut-offs: Cook's D > 4/n, |DFBETAS| > 2/√n, leverage > 2(k+1)/n, VIF > 5 (concern) or > 10 (serious).
7. Ask before pushing to GitHub. Publishing to Posit Connect Cloud is done by the user.

## Files
- `R/01_generate_data.R`, `R/02_linear_analysis.R`, `R/03_logistic_analysis.R`
- `data/dataset1_linear.csv`, `data/dataset2_logistic.csv`
- `docs/data_generation.md`
- `regression_assignment.qmd`: the submission
- `references.bib`, `manifest.json`

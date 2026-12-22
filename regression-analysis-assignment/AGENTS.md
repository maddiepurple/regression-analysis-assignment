# AGENTS.md: Regression Analysis Assignment

These rules apply to this folder only. They **override** the root `AGENTS.md`, which is for the hba1c project.

## Task
Prof Kim's Statistical Analysis Assignment: linear regression of QOL on simulated Dataset 1 (400 rows; Model 2 adds `phys_activity:obesity`) and logistic regression of poor sleep quality on real MPH dissertation data (Dataset 2, n = 391; Model 2 adds `anxiety:chronic`). EDA, model checking, influence analysis and interpretation, delivered in a Quarto report.

## Group members
- Dr. Aidil Hasibuan bin Abd Rahman (24203204)
- Dr. Amalina binti Anuar (24203205)
- Dr. Yazreen Najihah binti Mohd Nor (24203206)
- Dr. Madiihah binti Mohamad Nasriff (24203199)

## Rules
1. Follow the assignment document part by part (A to E). Section headers in the report match the parts.
2. Dataset 1 is simulated with `set.seed(2024)` in `R/01_generate_data.R`. Don't change the seed or parameters without updating `docs/data_generation.md`.
   Dataset 2 is **real, confidential** participant data in `data/private/` (git-ignored). Never commit, push or publish it, and never print individual rows in the report: show grouped results and diagnostics only. Posit gets the pre-rendered HTML (static manifest).
3. Packages: tidyverse, gtsummary, broom, corrplot, lmtest, car, performance, plotly, patchwork, knitr, rsconnect.
4. Every Quarto chunk has a `#| label:`, every figure has a `fig-cap` and every table has a `tbl-cap`.
5. Interpretation: say "significantly associated" only when p < 0.05; linear regression reports β, logistic regression reports OR (and log-odds).
6. Cut-offs: Cook's D > 4/n, |DFBETAS| > 2/√n, leverage > 2(k+1)/n, VIF > 5 (concern) or > 10 (serious).
7. Ask before pushing to GitHub. Publishing to Posit Connect Cloud is done by the user.

## Files
- `R/01_generate_data.R`, `R/02_linear_analysis.R`, `R/03_logistic_analysis.R`
- `data/dataset1_linear.csv` (simulated); `data/private/` (real Dataset 2, git-ignored)
- `R/00_prepare_sleep_data.R`: cleans the private survey export into `data/private/dataset2_sleep.csv`
- `docs/data_generation.md`
- `regression_assignment.qmd`: the submission
- `references.bib`, `manifest.json`
- `EVALUATION.md`: evaluation checklist and answer key
- `../.claude/skills/rreaaapp-regression-assignment/SKILL.md`: RREAAAPP skill for this assignment, with evaluation steps

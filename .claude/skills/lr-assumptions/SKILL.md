---
name: lr-assumptions
description: Step 4 of RREAAAPP linear regression. State the assumptions of multiple linear regression from the lecture notes and say where each is checked. Use after lr-explore.
---

# Assumptions

## The assumptions (lecture notes)
| # | Assumption | How it is checked |
|---|---|---|
| 1 | The X values are **fixed** (non-random) | Study design; results apply to the X values observed |
| 2 | For each set of X values, Y is **normally distributed** | Q-Q plot, histogram of residuals, `shapiro.test()` |
| 3 | The variances of Y are **equal** across X (homoscedasticity) | Residuals vs fitted plot, `lmtest::bptest()` |
| 4 | The Y values are **independent** | Study design (one record per person) |
| 5 | **Linearity**: the model is correctly specified | Residuals vs fitted and residuals vs each covariate show no curve |
| 6 | **No multicollinearity** among covariates | Correlation r ≤ 0.7 (`lr-explore`) |

The error term is ε ~ N(0, σ²), independent.

## Note
- Assumptions are tested **after** fitting the model (lecture: Model assumptions).
- If they fail, the lecture's remedial measures are transformation (log, square root, Box-Cox), centering, or removing highly correlated covariates.

Next step: `lr-analyze`

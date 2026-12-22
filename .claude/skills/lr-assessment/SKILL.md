---
name: lr-assessment
description: Step 6 of RREAAAPP linear regression. Assess the final model - overall fit (R-squared, F test), residual checks, normality and equal variance tests, outliers, leverage, Cook's distance - using broom. Use after lr-analyze.
---

# Assessment

## Do
1. Check overall model fit.
2. Check the assumptions with residual plots and tests.
3. Find outliers, high-leverage and influential observations.
4. Refit without the influential observations and compare.

## R code
```r
library(broom)
library(lmtest)

# 1. Overall fit: R2, adjusted R2, F test
glance(mod.final)

# 2. Diagnostic plots
par(mfrow = c(2, 2)); plot(mod.final); par(mfrow = c(1, 1))

res <- augment(mod.final, data = data2)
ggplot(res, aes(fbs, .resid)) + geom_point() + geom_smooth()  # repeat per covariate
ggplot(res, aes(.resid)) + geom_histogram()

shapiro.test(residuals(mod.final))   # works for n up to 5000
bptest(mod.final)

# 3. Influential observations
k <- length(coef(mod.final)) - 1
n <- nobs(mod.final)
influen <- res %>%
  filter(.std.resid > 2 | .std.resid < -2 |
         .hat > (2 * k + 2) / n | .cooksd > 4 / n)
nrow(influen)

# 4. Refit without them
data2.clean <- res %>% anti_join(influen, by = "codesub")
mod.final2 <- update(mod.final, data = data2.clean)
tidy(mod.final, conf.int = TRUE)
tidy(mod.final2, conf.int = TRUE)
```

## Cut-offs (lecture and practical)
| Measure | Flag when |
|---|---|
| Standardized residual | > 2 or < -2 |
| Leverage (`.hat`) | > (2k + 2)/n |
| Cook's distance | > 4/n (or close to 1) |

## Interpret
- R² is the proportion of variation in hba1c explained. Use **adjusted R²** to compare models with different numbers of covariates.
- F test p < 0.05 means at least one β is not 0.
- Shapiro-Wilk p < 0.05 means the residuals are not normal. Breusch-Pagan p < 0.05 means unequal variance.
- If the β values change a lot without the influential points, report it.
- Remedial measures (lecture): transform Y (log, `MASS::boxcox(mod.final)`) or covariates.

Next step: `lr-presentation`

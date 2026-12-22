---
name: lr-analyze
description: Step 5 of RREAAAPP linear regression. Fit univariable and multivariable linear regression with lm(), do variable selection with stepAIC, compare models with anova. No interaction terms. Use after lr-assumptions.
---

# Analyze

## Do
1. Fit the constant-only model.
2. Fit a **univariable** model for each covariate.
3. Fit the **multivariable** model with all candidate covariates (no interaction).
4. Use **variable selection** (backward, forward, both) with `MASS::stepAIC()`.
5. Choose the final model with both the selection results and subject knowledge.
6. Compare nested models with `anova()`.
7. Check for confounding: compare univariable β with adjusted β.

## R code
```r
library(broom)

# 1. Constant-only model
mod0 <- lm(hba1c ~ 1, data = data2)

# 2. Univariable models (example)
mod.fbs <- lm(hba1c ~ fbs, data = data2)
tidy(mod.fbs, conf.int = TRUE)
# repeat for age, gender, crural, bmi, waist, msbpr, mdbpr, ldl, hdl

# 3. Multivariable model
mod.full <- lm(hba1c ~ fbs + age + gender + crural + bmi + waist +
                 msbpr + mdbpr + ldl + hdl, data = data2)
tidy(mod.full, conf.int = TRUE)

# 4. Variable selection (do not load MASS with library())
step.bw   <- MASS::stepAIC(mod.full, direction = "backward")
step.fw   <- MASS::stepAIC(mod0, direction = "forward",
                           scope = list(upper = mod.full, lower = mod0))
step.both <- MASS::stepAIC(mod0, direction = "both",
                           scope = list(upper = mod.full, lower = mod0))
formula(step.bw); formula(step.fw); formula(step.both)

# 5-6. Final model and comparison
mod.final <- lm(<chosen formula>, data = data2)
anova(mod.final, mod.full)
```

## Interpret
- β = change in mean hba1c for one unit increase in X, **holding the other covariates constant**.
- For a factor, β = difference in mean hba1c compared with the reference group.
- `anova()` p < 0.05 means the models differ, so keep the bigger model. p ≥ 0.05 means the simpler model is enough.
- A large change in β after adjustment suggests confounding.
- Warning (practical): don't let automatic selection decide alone when the aim is explanation.

Next step: `lr-assessment`

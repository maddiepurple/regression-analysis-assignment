---
name: lr-reason
description: Step 1 of RREAAAPP linear regression. State the outcome, the covariates and the aim before any analysis. Use at the start of a linear regression project.
---

# Reason

## Do
1. Name the **outcome**: `hba1c` (mmol/l). It is numerical (continuous).
2. State the **aim**: find the relationship between hba1c and the independent variables, using multiple linear regression in R.
3. List the **candidate covariates** and their type:

| Variable | Meaning | Type |
|---|---|---|
| fbs | fasting blood sugar (mmol/l) | numerical |
| age | age (years) | numerical |
| gender | female / male | categorical |
| crural | urban / rural | categorical |
| bmi | weight / height² (kg/m²) | numerical (created) |
| waist | waist circumference (cm) | numerical |
| msbpr | mean systolic BP (mmHg) | numerical |
| mdbpr | mean diastolic BP (mmHg) | numerical |
| ldl | LDL cholesterol (mmol/l) | numerical |
| hdl | HDL cholesterol (mmol/l) | numerical |

## Why linear regression?
- The outcome is continuous.
- We assume hba1c is **normally distributed** given the covariates (lecture: Motivation).
- Covariates can be numerical, categorical or a mix.

## Model
Y = β0 + β1X1 + ... + βkXk + ε, where ε ~ N(0, σ²)

Next step: `lr-read`

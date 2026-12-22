---
name: lr-read
description: Step 2 of RREAAAPP linear regression. Read the Stata dataset datamssm_a.dta with haven and turn labelled variables into factors. Use after lr-reason.
---

# Read

## Do
1. Load the packages.
2. Read `datamssm_a.dta` with `haven::read_dta()`.
3. Look at the data with `glimpse()`.
4. Fix the variables: change Stata labelled variables (hpt, smoking, dmdx, gender, crural) into factors. Keep the original variable names.

## R code
```r
library(tidyverse)
library(haven)
library(here)

data1 <- read_dta(here("data", "datamssm_a.dta"), .name_repair = "unique")
glimpse(data1)

data1 <- data1 %>%
  mutate(across(where(is.labelled), as_factor))
glimpse(data1)
```

## Check
- 4,340 rows, 21 columns.
- `gender` and `crural` now show as `<fct>` with levels female/male and urban/rural.
- `codesub` is an ID, not a covariate.

Next step: `lr-explore`

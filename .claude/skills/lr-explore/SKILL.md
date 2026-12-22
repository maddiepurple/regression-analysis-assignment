---
name: lr-explore
description: Step 3 of RREAAAPP linear regression. Explore the data for missing values, outliers, data-entry errors, distributions and correlations using tidyverse and gtsummary. Use after lr-read.
---

# Explore

## Do
1. Summarise all variables.
2. Count missing data.
3. Create `bmi`.
4. Plot numerical variables (histogram, box plot) and categorical variables (bar chart).
5. **Flag** possible data-entry errors. Do not remove them.
6. Check correlations between numerical covariates (r > 0.7 suggests collinearity).
7. Make the complete-case analysis dataset.

## R code
```r
library(gtsummary)
library(corrplot)

# 1-2. Summary and missing data
data1 %>% select(-codesub) %>%
  tbl_summary(statistic = all_continuous() ~ "{mean} ({sd})")
colSums(is.na(data1))

# 3. Create bmi
data1 <- data1 %>% mutate(bmi = weight / height^2)

# 4. Numerical: histogram and box plot
ggplot(data1, aes(hba1c)) + geom_histogram()
ggplot(data1, aes(y = hba1c)) + geom_boxplot()
# repeat for fbs, age, bmi, waist, msbpr, mdbpr, ldl, hdl

# 4. Categorical: bar chart
ggplot(data1, aes(gender)) + geom_bar()
ggplot(data1, aes(crural)) + geom_bar()

# 5. Flag possible data-entry errors (practical thresholds)
data1 %>% filter(hba1c <= 2.5 | ldl <= 0.5 | mdbpr < 40) %>%
  select(codesub, hba1c, ldl, mdbpr)

# 6. Correlation
data1 %>%
  select(fbs, age, bmi, waist, msbpr, mdbpr, ldl, hdl) %>%
  cor(use = "complete.obs") %>%
  corrplot(method = "number")

# 7. Analysis dataset (complete cases)
data2 <- data1 %>%
  select(codesub, hba1c, fbs, age, gender, crural, bmi,
         waist, msbpr, mdbpr, ldl, hdl) %>%
  drop_na()
```

## Check
- Which variables have missing values? (fbs has the most.)
- Is hba1c right-skewed? Any extreme values?
- Implausible values (for example hba1c = 0.2) are **flagged only**. They will show up later as outliers or influential points.
- Correlated pairs (r > 0.7): bmi and waist? msbpr and mdbpr?

Next step: `lr-assumptions`

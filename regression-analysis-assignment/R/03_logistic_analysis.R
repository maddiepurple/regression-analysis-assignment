# =============================================================================
# 03_logistic_analysis.R
# Dataset 2: multiple logistic regression of depression
# Parts B (EDA), C (models), D (model checking) and E (results).
# The same code, with narrative, is in regression_assignment.qmd.
# =============================================================================

library(tidyverse)
library(here)
library(gtsummary)
library(broom)
library(corrplot)
library(car)
library(performance)

# ---- Read data --------------------------------------------------------------
dataset2 <- read_csv(here("data", "dataset2_logistic.csv"), show_col_types = FALSE) %>%
  mutate(obesity = factor(obesity, levels = c("not obese", "obese")),
         depression = factor(depression, levels = c("not depressed", "depressed")))

# ---- Part B: exploratory data analysis --------------------------------------
dataset2 %>%
  select(-id) %>%
  tbl_summary(by = depression,
              type = all_continuous() ~ "continuous2",
              statistic = all_continuous() ~ c("{mean} ({sd})",
                                               "{median} ({p25}, {p75})")) %>%
  add_overall()

# Histograms
dataset2 %>%
  pivot_longer(c(years_working, phys_activity)) %>%
  ggplot(aes(value)) +
  geom_histogram(bins = 25) +
  facet_wrap(~ name, scales = "free")

# Box plots by depression and by obesity
dataset2 %>%
  pivot_longer(c(years_working, phys_activity)) %>%
  ggplot(aes(depression, value)) +
  geom_boxplot() +
  facet_wrap(~ name, scales = "free_y")
dataset2 %>%
  pivot_longer(c(years_working, phys_activity)) %>%
  ggplot(aes(obesity, value)) +
  geom_boxplot() +
  facet_wrap(~ name, scales = "free_y")

# Scatter plot between continuous covariates
ggplot(dataset2, aes(years_working, phys_activity)) + geom_point()

# Bar plots
ggplot(dataset2, aes(obesity)) + geom_bar()
ggplot(dataset2, aes(depression, fill = obesity)) + geom_bar(position = "dodge")

# Correlation matrix
cor2 <- cor(dataset2 %>% select(years_working, phys_activity))
round(cor2, 2)
corrplot(cor2, method = "number")

# ---- Part C: regression models ----------------------------------------------
log_m1 <- glm(depression ~ years_working + phys_activity + obesity,
              family = binomial, data = dataset2)
log_m2 <- glm(depression ~ years_working + phys_activity + obesity + phys_activity:obesity,
              family = binomial, data = dataset2)

tidy(log_m1, conf.int = TRUE, exponentiate = TRUE)   # odds ratios
tidy(log_m2, conf.int = TRUE, exponentiate = TRUE)

# Model comparison: likelihood ratio test and AIC
anova(log_m1, log_m2, test = "Chisq")
AIC(log_m1, log_m2)
r2_mcfadden(log_m2)
r2_nagelkerke(log_m2)

# ---- Part D: model checking (Model 2) ---------------------------------------
# Linearity in the logit: Box-Tidwell (x * log(x) terms; +1 because of zeros)
bt <- glm(depression ~ years_working + phys_activity + obesity + phys_activity:obesity +
            I((years_working + 1) * log(years_working + 1)) +
            I((phys_activity + 1) * log(phys_activity + 1)),
          family = binomial, data = dataset2)
tidy(bt) %>% filter(str_detect(term, "log"))

# Independence: by design (one independent row per worker)

# Multicollinearity: VIF, then centre phys_activity to remove structural collinearity
vif(log_m1)
vif(log_m2)
dataset2 <- dataset2 %>% mutate(phys_activity_c = phys_activity - mean(phys_activity))
log_m2_c <- glm(depression ~ years_working + phys_activity_c + obesity + phys_activity_c:obesity,
                family = binomial, data = dataset2)
vif(log_m2_c)

# Influence: Cook's distance, DFBETAS, leverage
n <- nobs(log_m2)
k <- length(coef(log_m2)) - 1
infl <- tibble(id = dataset2$id,
               cooks = cooks.distance(log_m2),
               leverage = hatvalues(log_m2),
               max_dfbetas = apply(abs(dfbetas(log_m2)), 1, max))

infl %>%
  summarise(cooks_flag = sum(cooks > 4 / n),
            leverage_flag = sum(leverage > 2 * (k + 1) / n),
            dfbetas_flag = sum(max_dfbetas > 2 / sqrt(n)))

# Sensitivity: refit without points flagged by Cook's distance (odds ratios)
log_m2_drop <- update(log_m2, data = dataset2 %>% filter(infl$cooks <= 4 / n))
cbind(all_data = exp(coef(log_m2)), without_flagged = exp(coef(log_m2_drop)))

# ---- Part E: results --------------------------------------------------------
tbl_merge(
  list(tbl_regression(log_m1, exponentiate = TRUE) %>% add_glance_table(include = c(AIC)),
       tbl_regression(log_m2, exponentiate = TRUE) %>% add_glance_table(include = c(AIC))),
  tab_spanner = c("**Model 1**", "**Model 2**")
)

# Interaction plot: predicted probability of depression vs physical activity
grid <- expand_grid(phys_activity = seq(0, 10, 0.1),
                    obesity = factor(c("not obese", "obese"), levels = c("not obese", "obese")),
                    years_working = mean(dataset2$years_working))
p <- predict(log_m2, grid, type = "link", se.fit = TRUE)
pred <- grid %>% mutate(prob = plogis(p$fit),
                        lwr = plogis(p$fit - 1.96 * p$se.fit),
                        upr = plogis(p$fit + 1.96 * p$se.fit))

ggplot(pred, aes(phys_activity, prob, colour = obesity, fill = obesity)) +
  geom_ribbon(aes(ymin = lwr, ymax = upr), alpha = 0.2, colour = NA) +
  geom_line(linewidth = 1) +
  labs(x = "Physical activity score", y = "Predicted probability of depression")

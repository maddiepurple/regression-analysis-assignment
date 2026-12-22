# =============================================================================
# 03_logistic_analysis.R
# Dataset 2: multiple logistic regression of poor sleep quality (PSQI > 5)
# among government retirees in Kelantan (real MPH dissertation data, n = 391).
# Parts B (EDA), C (models), D (model checking) and E (results).
# The same code, with narrative, is in regression_assignment.qmd.
#
# Run R/00_prepare_sleep_data.R first (needs the private raw data file).
# =============================================================================

library(tidyverse)
library(here)
library(gtsummary)
library(broom)
library(corrplot)
library(car)
library(performance)

# ---- Read data (private file, not in the public repository) -----------------
dataset2 <- read_csv(here("data", "private", "dataset2_sleep.csv"), show_col_types = FALSE) %>%
  mutate(poor_sleep = factor(poor_sleep, levels = c("good", "poor")),
         education = factor(education, levels = c("certificate and below", "diploma and above")),
         chronic = factor(chronic, levels = c("no", "yes"))) %>%
  select(poor_sleep, age, education, chronic, depression, anxiety, stress)

# ---- Part B: exploratory data analysis --------------------------------------
dataset2 %>%
  tbl_summary(by = poor_sleep,
              type = all_continuous() ~ "continuous2",
              statistic = all_continuous() ~ c("{mean} ({sd})",
                                               "{median} ({p25}, {p75})")) %>%
  add_overall()

# Histograms
dataset2 %>%
  pivot_longer(c(age, depression, anxiety, stress)) %>%
  ggplot(aes(value)) +
  geom_histogram(bins = 20) +
  facet_wrap(~ name, scales = "free")

# Box plots by sleep quality and by chronic illness
dataset2 %>%
  pivot_longer(c(age, depression, anxiety, stress)) %>%
  ggplot(aes(poor_sleep, value)) +
  geom_boxplot() +
  facet_wrap(~ name, scales = "free_y")
dataset2 %>%
  pivot_longer(c(age, depression, anxiety, stress)) %>%
  ggplot(aes(chronic, value)) +
  geom_boxplot() +
  facet_wrap(~ name, scales = "free_y")

# Scatter plots between continuous variables
ggplot(dataset2, aes(anxiety, stress, colour = poor_sleep)) + geom_jitter()
ggplot(dataset2, aes(depression, stress, colour = poor_sleep)) + geom_jitter()

# Bar plots
ggplot(dataset2, aes(poor_sleep)) + geom_bar()
ggplot(dataset2, aes(education, fill = poor_sleep)) + geom_bar(position = "fill")
ggplot(dataset2, aes(chronic, fill = poor_sleep)) + geom_bar(position = "fill")

# Correlation matrix (DASS-21 subscales are highly correlated)
cor2 <- cor(dataset2 %>% select(age, depression, anxiety, stress))
round(cor2, 2)
corrplot(cor2, method = "number")

# ---- Part C: regression models ----------------------------------------------
log_m1 <- glm(poor_sleep ~ age + education + chronic + depression + anxiety + stress,
              family = binomial, data = dataset2)
log_m2 <- glm(poor_sleep ~ age + education + chronic + depression + anxiety + stress +
                anxiety:chronic,
              family = binomial, data = dataset2)

tidy(log_m1, conf.int = TRUE, exponentiate = TRUE)   # adjusted odds ratios
tidy(log_m2, conf.int = TRUE, exponentiate = TRUE)

# Model comparison: likelihood ratio test, AIC, pseudo R-squared
anova(log_m1, log_m2, test = "Chisq")
AIC(log_m1, log_m2)
r2_mcfadden(log_m1)
r2_nagelkerke(log_m1)

# Goodness of fit (Hosmer-Lemeshow, 10 groups) and discrimination (AUC)
performance_hosmer(log_m1, n_bins = 10)
performance_hosmer(log_m2, n_bins = 10)

auc <- function(model) {          # Mann-Whitney form of the AUC
  y <- model$y; p <- fitted(model)
  n1 <- sum(y == 1); n0 <- sum(y == 0)
  (sum(rank(p)[y == 1]) - n1 * (n1 + 1) / 2) / (n1 * n0)
}
auc(log_m1)
auc(log_m2)

# ---- Part D: model checking (Model 2) ---------------------------------------
# Linearity in the logit: Box-Tidwell (x * log(x) terms; +1 for scores with zeros)
bt <- glm(poor_sleep ~ age + education + chronic + depression + anxiety + stress +
            anxiety:chronic +
            I(age * log(age)) +
            I((depression + 1) * log(depression + 1)) +
            I((anxiety + 1) * log(anxiety + 1)) +
            I((stress + 1) * log(stress + 1)),
          family = binomial, data = dataset2)
tidy(bt) %>% filter(str_detect(term, "log"))

# Independence: by design (one anonymous questionnaire per retiree)

# Multicollinearity: VIF, then centre anxiety
vif(log_m1)
vif(log_m2)
dataset2 <- dataset2 %>% mutate(anxiety_c = anxiety - mean(anxiety))
log_m2_c <- glm(poor_sleep ~ age + education + chronic + depression + anxiety_c + stress +
                  anxiety_c:chronic,
                family = binomial, data = dataset2)
vif(log_m2_c)

# Influence: Cook's distance, DFBETAS, leverage
n <- nobs(log_m2)
k <- length(coef(log_m2)) - 1
infl <- tibble(obs = seq_len(n),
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

# Interaction plot: predicted probability of poor sleep vs anxiety by chronic illness
grid <- expand_grid(anxiety = seq(0, 15, 0.1),
                    chronic = factor(c("no", "yes"), levels = c("no", "yes")),
                    age = mean(dataset2$age),
                    education = factor("diploma and above", levels = levels(dataset2$education)),
                    depression = mean(dataset2$depression),
                    stress = mean(dataset2$stress))
p <- predict(log_m2, grid, type = "link", se.fit = TRUE)
pred <- grid %>% mutate(prob = plogis(p$fit),
                        lwr = plogis(p$fit - 1.96 * p$se.fit),
                        upr = plogis(p$fit + 1.96 * p$se.fit))

ggplot(pred, aes(anxiety, prob, colour = chronic, fill = chronic)) +
  geom_ribbon(aes(ymin = lwr, ymax = upr), alpha = 0.2, colour = NA) +
  geom_line(linewidth = 1) +
  labs(x = "DASS-21 anxiety score", y = "Predicted probability of poor sleep")

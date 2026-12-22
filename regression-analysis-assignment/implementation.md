# Implementation Plan: Statistical Analysis Assignment (Prof Kim)

> Status: **DRAFT, not executed.** Waiting for your approval.

## Group members (YAML author + members list)
- Dr. Aidil Hasibuan bin Abd Rahman (24203204)
- Dr. Amalina binti Anuar (24203205)
- Dr. Yazreen Najihah binti Mohd Nor (24203206)
- Dr. Madiihah binti Mohamad Nasriff (24203199)

## How this differs from the hba1c project
| hba1c project | This assignment |
|---|---|
| Real data (`datamssm_a.dta`) | **Simulated** data, 2 datasets × 400 rows |
| Linear regression only | **Linear + logistic** |
| No interaction | **With** the phys_activity × obesity interaction (Model 2) |
| Course packages only | Adds **car** (VIF, Box-Tidwell), **performance** (pseudo-R²), **rsconnect** (Posit manifest) |

This folder gets its own `AGENTS.md`, which overrides the root rules for this assignment only.

## Folder and repo
```
CA logistic linear regression/
└── regression-analysis-assignment/      <- assignment subfolder (same repo)
    ├── README.md                         (professional README, link to Posit report)
    ├── AGENTS.md, implementation.md
    ├── R/
    │   ├── 01_generate_data.R            (simulates both datasets, set.seed)
    │   ├── 02_linear_analysis.R          (EDA, models, diagnostics: linear)
    │   └── 03_logistic_analysis.R        (EDA, models, diagnostics: logistic)
    ├── data/
    │   ├── dataset1_linear.csv
    │   └── dataset2_logistic.csv
    ├── docs/data_generation.md           (how and why the data were generated)
    ├── regression_assignment.qmd         (the submission)
    ├── references.bib
    └── manifest.json                     (for Posit Connect Cloud)
```
**Decided:** keep it in this subfolder of the current repo and **rename the GitHub repo** from `linear-regression-rreaaapp` to **`regression-analysis-assignment`**. The root README will point markers to this subfolder first. Renaming needs you (GitHub > repo Settings > Repository name), because the GitHub CLI isn't logged in. Then I update the local remote.

---

## Part A: Data generation (`R/01_generate_data.R`)
"Generative AI of your choice" = Claude (Anthropic). This is stated honestly in `docs/data_generation.md`, with the prompt summary. `set.seed(2024)`.

**Covariates (same recipe for both datasets, generated separately):**
| Variable | Simulation | Why |
|---|---|---|
| years_working | `runif(400, 0, 40)`, rounded to 1 dp | Uniform across a working career |
| phys_activity | `rnorm(400, 5, 2)`, clipped to 0–10 | Most people moderate, few at the extremes |
| obesity | Bernoulli with P(obese) falling as activity rises (about 30% obese overall) | Realistic: less active people are more often obese. Gives a small, discussable correlation |

**Dataset 1 (linear):**
`qol = 55 − 0.25·years + 3·phys_activity − 10·obese + 1.5·phys_activity·obese + ε`, ε ~ N(0, 8), clipped to 0–100.
- Story: activity raises QOL, and **more strongly in obese people** (positive interaction).

**Dataset 2 (logistic):**
`logit(p) = −0.5 + 0.03·years − 0.30·phys_activity + 1.2·obese − 0.25·phys_activity·obese`, depression ~ Bernoulli(p).
- Story: activity lowers the odds of depression, and **more strongly in obese people**.
- Outcome coded as factor `"not depressed"` (reference) / `"depressed"`.

Checks in the script: ranges, % obese, % depressed, and that the true parameters are recovered roughly.

## Part B: EDA (each dataset)
- Summary table: mean, SD, median, IQR (continuous); n (%) (categorical), using `gtsummary::tbl_summary` with `"{mean} ({sd}); {median} ({p25}, {p75})"`
- Histograms: qol, years_working, phys_activity
- Box plots: each continuous variable by obesity (and by depression for dataset 2)
- Scatter plots: qol vs years_working and qol vs phys_activity, coloured by obesity; years vs activity
- Bar plots: obesity (and depression)
- Correlation matrix: `cor()` + `corrplot`
- One or two sentences of interpretation under each figure

## Part C: Regression
- Linear: `m1 <- lm(qol ~ years_working + phys_activity + obesity)`, `m2 <- update(m1, . ~ . + phys_activity:obesity)`
- Logistic: same formulas with `glm(family = binomial)`
- Comparison: `anova(m1, m2)` (F test) for linear; `anova(m1, m2, test = "Chisq")` (likelihood ratio test) plus AIC for logistic
- Extra insight: compare the estimates with the **true simulation values** (we know the truth)

## Part D: Model checking
**Linear (Model 2):**
| Check | Method |
|---|---|
| Linearity | Residuals vs fitted; residuals vs each continuous covariate |
| Normality | Q-Q plot, residual histogram, `shapiro.test()` |
| Homoscedasticity | Scale-location plot, `lmtest::bptest()` |
| Independence | Study design + `lmtest::dwtest()` (Durbin-Watson) |

**Logistic (Model 2):**
| Check | Method |
|---|---|
| Linearity in the logit | Box-Tidwell test (add x·log(x) terms) + logit vs predictor plot |
| Independence | Study design (one row per person) |
| Multicollinearity | `car::vif()`; show that centering phys_activity lowers the VIF of the interaction (lecture: centering) |

**Influence (both):** Cook's distance (> 4/n), DFBETAS (> 2/√n), leverage (> 2(k+1)/n), using `cooks.distance()`, `dfbetas()`, `hatvalues()` and `broom::augment()`. List the flagged observations, refit without them, compare coefficients. Suggest remedial measures.

## Part E: Results and interpretation
- **Tables** (gtsummary `tbl_regression` + `add_glance_table`), Model 1 and Model 2 side by side (`tbl_merge`):
  - Linear: β, SE, 95% CI, p; R², adjusted R², F statistic (and its p)
  - Logistic: log-odds β, SE, **OR**, 95% CI, p; AIC, McFadden and Nagelkerke pseudo-R² (`performance`)
- **Interaction plots** (ggplot, predicted values with 95% CI bands):
  - Predicted QOL vs phys_activity, one line each for obese and not obese
  - Predicted probability of depression vs phys_activity, one line each for obese and not obese
- **Narrative:** main effects, the interaction (the slope of activity in each obesity group), Model 1 vs Model 2, practical significance (for example the QOL gain per 2-point activity increase), assumption violations, influential points, limitations (simulated data, cross-sectional, clipping at 0/100), suggestions

## Quarto document requirements (checklist)
- [ ] YAML: title, author (4 members), date, `format: html` (embed-resources, toc, code-fold)
- [ ] Members listed in the body
- [ ] Section headers: Part A to Part E
- [ ] Every chunk labelled (`#| label:`), with options (`echo`, `warning`)
- [ ] Every figure has `fig-cap` and every table has `tbl-cap` (cross-referenced)
- [ ] Narrative text throughout
- [ ] References (`references.bib`): course texts (Musa et al. 2024; Katz 2011; Kleinbaum 2010; Hosmer & Lemeshow 2013) and the R packages
- [ ] Link to the GitHub repo

## Publishing (needs your action)
1. **GitHub:** you rename the repo to **regression-analysis-assignment** (Settings > General > Repository name), then I update the remote and push.
2. **Posit Connect Cloud:** I add `manifest.json` (`rsconnect::writeManifest()`). You sign in at connect.posit.cloud, choose **Publish > Quarto > from GitHub**, pick the repo and `regression-analysis-assignment/regression_assignment.qmd`, and set visibility to **Public**. I can't sign in for you.

## Packages to install (with your OK)
`performance`, `rsconnect`, `plotly` (car is already installed). plotly gives interactive versions of the two interaction plots.

## Build order (after approval)
1. Folder, AGENTS.md
2. `01_generate_data.R`, then run it to save the CSVs
3. `02_` and `03_` analysis scripts
4. `regression_assignment.qmd` (uses the CSVs and the same code)
5. Render, then check every requirement in the checklist above
6. README, docs, references, manifest
7. Push to GitHub (after you create the repo), then you publish to Posit

## Decisions (answered)
- Repo: rename the existing repo to regression-analysis-assignment; the assignment lives in this subfolder
- Interaction story: activity helps obese people **more** (linear +1.5, logistic −0.25)
- Interactive plotly interaction plots: **yes**

## Update: Dataset 2 replaced with real MPH data

At the user's request, the logistic part now uses real data from the MPH dissertation *Poor sleep quality among government retirees in Kelantan* (n = 391). The linear part (Dataset 1) is unchanged. The simulated Dataset 2 plan above is superseded.

- **Outcome:** `poor_sleep` (global PSQI > 5 = poor; good = reference).
- **Model 1:** `poor_sleep ~ age + education + chronic + depression + anxiety + stress` (the dissertation's candidate variables).
- **Model 2:** Model 1 + `anxiety:chronic` (continuous × binary interaction, as in the brief).
- **Privacy:** raw and cleaned data live in `data/private/` (git-ignored). The repo has the cleaning script `R/00_prepare_sleep_data.R`, and the data are available on request. The report shows no individual rows.
- **Part A** explains the change, the source, ethics approvals (JEPeM, NMRR) and the variable coding.
- **Posit:** the manifest is static (pre-rendered HTML), because Posit can't re-render without the private data.
- **Result:** Model 1 is preferred (LR test p = 0.20). Anxiety and stress are significant; the interaction is not.

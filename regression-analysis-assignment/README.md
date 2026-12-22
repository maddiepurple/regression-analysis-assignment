# Regression Analysis Assignment

Linear and logistic regression with a **physical activity × obesity interaction**, on two simulated datasets of 400 workers each.

**Rendered report (Posit Connect):** *link to be added after publishing*
**Repository:** <https://github.com/maddiepurple/regression-analysis-assignment>

## Group members
| Name | Matric number |
|---|---|
| Dr. Aidil Hasibuan bin Abd Rahman | 24203204 |
| Dr. Amalina binti Anuar | 24203205 |
| Dr. Yazreen Najihah binti Mohd Nor | 24203206 |
| Dr. Madiihah binti Mohamad Nasriff | 24203199 |

## What's inside
| Path | Description |
|---|---|
| `regression_assignment.qmd` | Main Quarto report (Parts A to E) |
| `regression_assignment.html` | Rendered, self-contained report |
| `R/01_generate_data.R` | Part A: simulates both datasets (`set.seed(2024)`) |
| `R/02_linear_analysis.R` | Dataset 1: EDA, linear models, diagnostics, results |
| `R/03_logistic_analysis.R` | Dataset 2: EDA, logistic models, diagnostics, results |
| `data/dataset1_linear.csv` | Raw data: qol, years_working, phys_activity, obesity |
| `data/dataset2_logistic.csv` | Raw data: depression, years_working, phys_activity, obesity |
| `docs/data_generation.md` | Data generation process, parameters and justification |
| `references.bib` | References cited in the report |
| `manifest.json` | Deployment file for Posit Connect Cloud |

## Models
| | Model 1 | Model 2 |
|---|---|---|
| Linear | `qol ~ years_working + phys_activity + obesity` | Model 1 + `phys_activity:obesity` |
| Logistic | `depression ~ years_working + phys_activity + obesity` | Model 1 + `phys_activity:obesity` |

## Key findings
- **QOL:** physical activity is associated with higher QOL, and the gain per activity point is significantly larger in obese workers (about 4.7 vs 3.0 points; interaction p < 0.001). Years working is associated with lower QOL. All linear model assumptions are met.
- **Depression:** physical activity is associated with lower odds of depression, with modest evidence that it is more protective in obese workers (OR per point about 0.57 vs 0.77; likelihood ratio test p = 0.044). The high VIF in Model 2 is structural and is removed by centring.
- **Influence:** the linear results are robust to influential points. The direction of the logistic results is stable, but their magnitude is sensitive.

## How to reproduce
1. Install R (≥ 4.3) and Quarto.
2. Install packages:
   ```r
   install.packages(c("tidyverse", "here", "gtsummary", "broom", "corrplot",
                      "lmtest", "car", "performance", "patchwork", "plotly", "knitr"))
   ```
3. Open this folder in Positron or RStudio and run:
   ```
   quarto render regression_assignment.qmd
   ```
   The report regenerates the data with `R/01_generate_data.R`, so the results are identical.

## Publishing to Posit Connect Cloud
1. Sign in at <https://connect.posit.cloud> with GitHub.
2. Choose **Publish > Quarto**, select this repository, the branch `main` and the file `regression-analysis-assignment/regression_assignment.qmd`.
3. After deployment, set **visibility to Public** and copy the link into this README.

## Use of generative AI
The simulation code was drafted with Claude (Anthropic) and reviewed, run and checked by the group (see `docs/data_generation.md`).

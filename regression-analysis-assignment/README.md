# Regression Analysis Assignment

Linear regression of **quality of life** (simulated data, 400 workers, physical activity × obesity interaction) and logistic regression of **poor sleep quality** among 391 government retirees in Kelantan (real MPH dissertation data, anxiety × chronic illness interaction).

**Rendered report (Posit Connect Cloud):** <https://01a29bdd-ac17-8c6c-2a0b-b7d3a3dadede.share.connect.posit.cloud/>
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
| `R/00_prepare_sleep_data.R` | Part A: cleans the private MPH survey export into Dataset 2 |
| `R/01_generate_data.R` | Part A: simulates Dataset 1 (`set.seed(2024)`) |
| `R/02_linear_analysis.R` | Dataset 1: EDA, linear models, diagnostics, results |
| `R/03_logistic_analysis.R` | Dataset 2: EDA, logistic models, diagnostics, results |
| `data/dataset1_linear.csv` | Raw data: qol, years_working, phys_activity, obesity |
| `data/private/` | Dataset 2 (real data): **not in this repository**, available on request |
| `docs/data_generation.md` | Data generation process, parameters and justification |
| `EVALUATION.md` | Checklist to evaluate the analysis, with an answer key |
| `../.claude/skills/rreaaapp-regression-assignment/SKILL.md` | RREAAAPP skill for this assignment, with evaluation steps |
| `references.bib` | References cited in the report |
| `manifest.json` | Deployment file for Posit Connect Cloud |

## Models
| | Model 1 | Model 2 |
|---|---|---|
| Linear | `qol ~ years_working + phys_activity + obesity` | Model 1 + `phys_activity:obesity` |
| Logistic | `poor_sleep ~ age + education + chronic + depression + anxiety + stress` | Model 1 + `anxiety:chronic` |

## Key findings
- **QOL:** physical activity is associated with higher QOL, and the gain per activity point is significantly larger in obese workers (about 4.7 vs 3.0 points; interaction p < 0.001). Years working is associated with lower QOL. All linear model assumptions are met.
- **Poor sleep quality (Model 1, preferred):** anxiety (adjusted OR 1.46 per point, 95% CI 1.24 to 1.74, p < 0.001) and stress (adjusted OR 1.24, 95% CI 1.05 to 1.47, p = 0.013) are significantly associated with poor sleep. Depression, age, education and chronic illness are not. The anxiety × chronic illness interaction is not significant (LR test p = 0.20), so Model 1 is preferred. The DASS-21 subscales are highly correlated (r up to 0.83), so the separate effects of depression and stress are imprecise.
- **Influence:** the linear results are robust to influential points. The direction of the logistic results is stable, but the size of the anxiety effect is sensitive to a small group of poor sleepers with low DASS-21 scores.

## How to reproduce
1. Install R (≥ 4.3) and Quarto.
2. Install packages:
   ```r
   install.packages(c("tidyverse", "here", "gtsummary", "broom", "corrplot",
                      "lmtest", "car", "performance", "patchwork", "plotly", "knitr", "readxl"))
   ```
3. Open this folder in Positron or RStudio and run:
   ```
   quarto render regression_assignment.qmd
   ```
   The report regenerates Dataset 1 with `R/01_generate_data.R`. Dataset 2 needs the private data file in `data/private/` (available from the authors on request); without it the report cannot be re-rendered, but the rendered `regression_assignment.html` is included.

## Publishing to Posit Connect Cloud
Because Dataset 2 is private, Posit cannot re-render the report from GitHub. The report is published as **static HTML** (`manifest.json` has `appmode: static`):
1. Sign in at <https://connect.posit.cloud> with GitHub.
2. Choose **Publish**, select this repository and branch `main`, and pick `regression-analysis-assignment/regression_assignment.html` as the primary file. (Or upload `regression_assignment.html` directly.)
3. After deployment, set **visibility to Public** and copy the link into this README.

## Data availability and ethics
Dataset 2 comes from the MPH dissertation *Poor sleep quality among government retirees in Kelantan* (JEPeM USM: USM/JEPeM/KK/25110969; NMRR ID-25-03756-YLH). To protect participant confidentiality the data are not published; they are available from the authors on reasonable request. The report shows grouped results only.

## Use of generative AI
The simulation code for Dataset 1 and the analysis code were drafted with Claude (Anthropic) and reviewed, run and checked by the group (see `docs/data_generation.md`).

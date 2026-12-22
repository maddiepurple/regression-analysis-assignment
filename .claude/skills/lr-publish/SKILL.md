---
name: lr-publish
description: Step 8 of RREAAAPP linear regression. Publish the project (skills, analysis, rendered report, data) to a public GitHub repository with git and the gh CLI. Use after lr-presentation. Always ask the user before creating the repository.
---

# Publish

## Do
1. Render the analysis to HTML.
2. Add `README.md` and `.gitignore` (leave out lecture files).
3. Make a git repository and commit.
4. **Ask the user**, then create the GitHub repository and push.

## Commands
```bash
quarto render analysis/linear_regression.qmd

git init
git add .
git commit -m "Linear regression RREAAAPP skills and analysis"

gh auth status
gh repo create <repo-name> --public --source . --push
```

## Check
- Open the repository link and see that README, skills, analysis and data are there.
- Lecture notes are **not** in the repository.

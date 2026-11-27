# SCM poll — validate `data/` with yamllint

- **Poll:** every minute (`pollSCM` in Jenkinsfile).
- **`when { changeset 'data/**' }`:** Jenkins decides if this commit touched `data/` (no custom bash).
- **`yamllint -c .rules/.yamllint data/`:** lints the whole `data/` folder when validation runs (simple, matches lesson validate).

If the commit did **not** change `data/`, the **Skip validate** stage runs.

Stages: **Commit** (log only; no second `checkout scm`) → **Validate data** or **Skip validate**.

**Script Path:** `pipelines/scm-poll/Jenkinsfile`

**Agent:** `pip install yamllint`

**Note:** `git diff HEAD~1` in the Validate stage is only to **print** changed paths in the log; linting uses `yamllint` on `data/` directly.
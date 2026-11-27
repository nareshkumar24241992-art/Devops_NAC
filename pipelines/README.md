# Pipelines (Jenkins lessons)

Teach **one folder per lesson**, then finish with **multistage**. Details: **[LESSONS.md](LESSONS.md)**.

| Lesson | Script Path |
|--------|-------------|
| 1 Checkout | `pipelines/checkout/Jenkinsfile` |
| 2 Validate | `pipelines/validate/Jenkinsfile` |
| 3 Plan | `pipelines/plan/Jenkinsfile` |
| 4 Deploy | `pipelines/deploy/Jenkinsfile` |
| **5 Multistage (all-in-one)** | `pipelines/multistage/Jenkinsfile` |
| **SCM poll on commit** | `pipelines/scm-poll/Jenkinsfile` |

**Job setup:** Pipeline from SCM → GitHub → Script Path → **Build Now** once → SCM poll every minute.

For **commit poll + validate `data/` only** (no deploy), use **`pipelines/scm-poll/Jenkinsfile`** — see [scm-poll/README.md](scm-poll/README.md).

**GitHub Actions (same set):** [`.github/workflows/README.md`](../.github/workflows/README.md).
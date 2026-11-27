# Pipelines (Jenkins lessons)

One folder per lesson. Details: **[LESSONS.md](LESSONS.md)**.

| Lesson | Script Path |
|--------|-------------|
| 1 Checkout | `pipelines/checkout/Jenkinsfile` |
| 2 Validate | `pipelines/validate/Jenkinsfile` |
| 3 Plan | `pipelines/plan/Jenkinsfile` |
| 4 Deploy | `pipelines/deploy/Jenkinsfile` |

**Job setup:** Pipeline from SCM → GitHub repo → Script Path (table above) → first **Build Now** → SCM poll every minute.

GitHub Actions (optional): [`.github/workflows/ci.yml`](../.github/workflows/ci.yml).
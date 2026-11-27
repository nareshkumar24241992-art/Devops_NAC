# Jenkins lessons — one folder per stage, then one multistage finale

Teach with **separate Script Paths** (lessons 1–4), then switch to the **multistage** pipeline so everything runs in one job.

| Lesson | Folder | Script Path | What runs |
|--------|--------|-------------|-----------|
| 1 | `checkout/` | `pipelines/checkout/Jenkinsfile` | Checkout |
| 2 | `validate/` | `pipelines/validate/Jenkinsfile` | + yamllint |
| 3 | `plan/` | `pipelines/plan/Jenkinsfile` | + terraform init/validate/plan |
| 4 | `deploy/` | `pipelines/deploy/Jenkinsfile` | + manual approve → apply |
| **5 Finale** | `multistage/` | `pipelines/multistage/Jenkinsfile` | **All of the above in one pipeline** |

## Why multistage at the end?

| Approach | Purpose |
|----------|---------|
| **4 separate Jenkinsfiles** | Easy to teach one concept per lab; change Script Path between classes |
| **`multistage/`** | Matches real NaC/GitLab CI: single pipeline with stages **Checkout → Validate → Plan → Deploy** |

Stages **1–5** in the multistage Jenkinsfile map to lessons **1–4** (plan and deploy are two visible stages in the finale).

All use **SCM poll** every minute — no GitHub webhook.

## Agent & credentials

| Lessons | Tools |
|---------|--------|
| 1 | Git |
| 2 | `yamllint` |
| 3–5 | + `terraform`, vManage reachability |

Lessons 3–5: Jenkins credential **`vmanage-pass`**.

## Teaching order

1. Lessons 1 → 4 on the same job (update Script Path each time).
2. **Finale:** Script Path → `pipelines/multistage/Jenkinsfile` — one build, stage view in Jenkins, approve at **5. Deploy**.
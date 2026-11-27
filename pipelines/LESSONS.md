# Jenkins lessons — one folder per stage

Create **one Pipeline job per lesson** (or change **Script Path** on the same job as you teach).

| Lesson | Folder | Script Path | Stages |
|--------|--------|-------------|--------|
| 1 | `checkout/` | `pipelines/checkout/Jenkinsfile` | Checkout |
| 2 | `validate/` | `pipelines/validate/Jenkinsfile` | Checkout → Validate (yamllint) |
| 3 | `plan/` | `pipelines/plan/Jenkinsfile` | + Terraform init/validate/plan |
| 4 | `deploy/` | `pipelines/deploy/Jenkinsfile` | + manual approval → apply |

All lessons use **SCM poll** every minute (`pollSCM('* * * * *')`) — no GitHub webhook.

## Jenkins agent tools

| Lesson | Needs |
|--------|--------|
| 1 | Git |
| 2 | `yamllint` (`pip install yamllint`) |
| 3–4 | + `terraform`, network to vManage in `main.tf` |

## Credentials (lessons 3–4)

Jenkins credential ID: **`vmanage-pass`** (Secret text).

## Demo flow

1. Run lesson 1 until green.
2. Point job at lesson 2 Script Path → push a YAML change → show lint failure/pass.
3. Lesson 3 → show plan output / artifacts `tfplan`, `plan.txt`.
4. Lesson 4 → poll triggers build → pause at **input** → approve → apply.
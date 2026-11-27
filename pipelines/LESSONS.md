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

## Troubleshooting

| Symptom | Cause | Fix |
|---------|--------|-----|
| `Profile with name 'NaC-Demo-Profile' already exists` (FPROF0001) | Profile **already on vManage** but **not in Terraform state** (prior manual/UI create, or Jenkins workspace wiped / no state file) | See **Duplicate profile** below |
| `dial tcp ... i/o timeout` | Jenkins cannot reach `vmanage_url` | Network/VPN or `TF_VAR_vmanage_url` |
| `Cannot apply incomplete plan` | Plan failed | `pipefail` on plan stage (latest Jenkinsfiles) |

### Duplicate profile (FPROF0001)

Terraform tried to **create** again because it has no record of the existing object.

Pick one:

1. **Adopt existing (recommended for demos)** — once on the Jenkins agent (with same creds as the job):

   ```bash
   terraform init -input=false
   # UUID from vManage: Configuration → Templates → Feature Profiles (or API list)
   terraform import sdwan_system_feature_profile.nac_demo_profile "<profile-uuid>"
   ```

   Next plan should show **no change** or only description drift.

2. **Delete in vManage** — remove **NaC-Demo-Profile** in the UI, then re-run pipeline apply.

3. **New name** — change `name` in `data/feature_profiles.nac.yaml`, push, plan/apply again.

**Jenkins:** For lesson 4+, avoid **Wipe out repository & force clone** on the job if you rely on local `terraform.tfstate` in the workspace. For production NaC, use a **remote Terraform backend** (S3, GitLab state, etc.).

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
# GitHub Actions ↔ Jenkins pipelines

| Workflow | Jenkins Script Path | Trigger |
|----------|---------------------|---------|
| [01-checkout.yml](01-checkout.yml) | `pipelines/checkout/Jenkinsfile` | push / PR / manual |
| [02-validate.yml](02-validate.yml) | `pipelines/validate/Jenkinsfile` | push / PR / manual |
| [03-plan.yml](03-plan.yml) | `pipelines/plan/Jenkinsfile` | push `main` / manual |
| [04-deploy.yml](04-deploy.yml) | `pipelines/deploy/Jenkinsfile` | **manual only** |
| [05-multistage.yml](05-multistage.yml) | `pipelines/multistage/Jenkinsfile` | push → validate+plan; deploy on manual |
| [06-scm-poll-data.yml](06-scm-poll-data.yml) | `pipelines/scm-poll/Jenkinsfile` | push/PR **only if `data/**` changes** |

## Secrets (plan / deploy)

**Settings → Secrets and variables → Actions**

| Secret | Value |
|--------|--------|
| `VMANAGE_PASSWORD` | vManage password for `admin` |

Plan/deploy jobs set `TF_VAR_vmanage_password` from this secret.

## Manual approval (like Jenkins `input`)

For **04-deploy** and **05-multistage** deploy:

1. **Settings → Environments → New environment** → name `vmanage`
2. Enable **Required reviewers**
3. Deploy jobs use `environment: vmanage` (approve in the Actions UI)

## Self-hosted runner (required for vManage)

Workflows use `runs-on: self-hosted`. Pre-install **`yamllint`** and **`terraform`** on the runner (no Python/pip in CI). **[SELF_HOSTED_RUNNER.md](../SELF_HOSTED_RUNNER.md)**.

## Notes

- Self-hosted runners must reach vManage (`main.tf` URL) for plan/apply — same network as Jenkins.
- **06** replaces Jenkins SCM poll for `data/` (path filters on push; no 1-minute poll).
- Push to `main` may run **02**, **03**, **05**, and **06** together on a `data/` change; that is expected.
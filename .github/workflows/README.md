# GitHub Actions

| Workflow | Trigger |
|----------|---------|
| [04-deploy.yml](04-deploy.yml) | **Manual only** — jobs **Checkout → Validate → Plan → Deploy** (`workflow_dispatch`) |
| [04-deploy-syntax.yml](04-deploy-syntax.yml) | **Reference only** — prints accepted values for `04-deploy` (no Terraform) |

## Secrets

**Settings → Secrets and variables → Actions**

| Secret | Value |
|--------|--------|
| `VMANAGE_PASSWORD` | vManage password for `admin` |

State file: **`/opt/devops-nac/terraform.tfstate`** on the self-hosted runner ($0; used when HCP free org cannot be created). Each deploy run saves a **state backup artifact**.

**HCP Terraform (optional later):** [docs/TERRAFORM_STATE_FREE.md](../../docs/TERRAFORM_STATE_FREE.md)

## Manual approval (like Jenkins `input`)

For **04-deploy**:

1. **Settings → Environments → New environment** → name `vmanage`
2. Enable **Required reviewers**
3. The deploy job uses `environment: vmanage` (approve in the Actions UI)

## Self-hosted runner (required for vManage)

The workflow uses `runs-on: self-hosted`. Pre-install **`yamllint`** and **`terraform`** on the runner (no Python/pip in CI). **[SELF_HOSTED_RUNNER.md](../SELF_HOSTED_RUNNER.md)**.

## Notes

- Self-hosted runners must reach vManage (`main.tf` URL) for plan/apply.
# Terraform state for this lab ($0)

## Current default: state on the self-hosted runner

HCP Terraform is **free**, but many users hit:

> **Free tier organizations created by user limit reached.**

That is often a **HashiCorp platform bug/quota** (empty org list but cannot create one). See [status](https://status.hashicorp.com/) and [Discuss thread](https://discuss.hashicorp.com/t/free-tier-organization-limit-reached-with-zero-organizations-visible/78745). Until you have an org, this repo uses **local backend** on the runner:

| Setting | Value |
|---------|--------|
| Path | `/opt/devops-nac/terraform.tfstate` |
| Cost | **$0** |
| Works with plan + deploy jobs | **Yes** — **same runner** (`[self-hosted, Linux, custom_deploy]`) must run both jobs |
| Risk | Wipe `/opt/devops-nac` → state lost (each deploy run uploads a **backup artifact**) |

**One-time on the Linux runner (if `sudo` prompts):**

```bash
sudo mkdir -p /opt/devops-nac
sudo chown -R "$(whoami)" /opt/devops-nac
```

GitHub secret required for deploy: **`VMANAGE_PASSWORD`** only.

---

## When HCP works again: switch to remote (recommended long-term)

1. Create org + **CLI-driven** workspace **`devops-nac`** on [app.terraform.io](https://app.terraform.io)
2. In `main.tf`, replace the `backend "local"` block with:

   ```hcl
   backend "remote" {}
   ```

3. Restore HCP `terraform init` in `.github/workflows/04-deploy.yml` (see `backend.remote.hcl.example` or git history)
4. Add secrets `TF_API_TOKEN`, `TF_CLOUD_ORGANIZATION`
5. Migrate state:  
   `terraform init -backend-config=backend.remote.hcl -migrate-state`

---

## HCP org limit — things to try first

| Action | Why |
|--------|-----|
| Use an **existing** org | Limit is “orgs **you created**”; joining someone else’s org is fine |
| **Sign out / different browser** | Stale session sometimes shows empty org list |
| Wait / check **HashiCorp status** | Known free-tier org creation incidents |
| **Support** via [HashiCorp Discuss](https://discuss.hashicorp.com/c/terraform-cloud/12) | Ask to clear phantom org quota |

---

## GCS / other buckets

Not used in this repo by default. GCS “Always Free” still needs Google **billing/prepayment** in many regions (including India).

---

## Local dev (Windows)

Default `main.tf` points at `/opt/devops-nac/...` for CI. On your laptop, either:

- `terraform init -reconfigure` with a temp local path (not committed), or  
- SSH to the runner and run Terraform there
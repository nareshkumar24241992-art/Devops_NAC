# Pipelines (optional Jenkins)

**Primary CI for this repo is [GitHub Actions](../.github/workflows/ci.yml)** — use that with GitHub.

Use Jenkins only if you already have a server and want a side-by-side demo.

## Checkout job (SCM poll)

1. **New Item** → **Pipeline** → `Devops_NAC-CI`
2. **Pipeline script from SCM** → **Git** → your **GitHub** repo
3. **Credentials** → PAT with `repo` scope (private repos)
4. **Script Path:** `pipelines/checkout/Jenkinsfile`
5. **Do not enable** GitHub hook trigger — the Jenkinsfile uses **`pollSCM('* * * * *')`** (every minute).

After the first manual **Build Now**, Jenkins loads the trigger from the Jenkinsfile. New commits on the configured branch show up within about a minute (no webhook, works with `localhost:8080`).
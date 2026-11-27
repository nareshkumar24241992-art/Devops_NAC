# Jenkins pipeline demos

Terraform and NaC data stay at the **repo root** (`main.tf`, `data/`). Each demo only changes how Jenkins runs.

| Demo | Folder | Script path | Jobs | What it shows |
|------|--------|-------------|------|----------------|
| **Simple** | `pipelines/simple/` | `pipelines/simple/Jenkinsfile` | 1 | Checkout → lint → plan → **auto-apply** |
| **Medium** | `pipelines/medium/` | `pipelines/medium/Jenkinsfile` | 1 | Parallel validate, plan artifacts, **manual approval** then apply |
| **Multi** | `pipelines/multi/` | `Jenkinsfile.ci` + `Jenkinsfile.deploy` | 2 | **CI** (plan only) + **CD** (separate job, approve, apply) |

## Jenkins setup (any demo)

1. Credential ID **`vmanage-pass`** (Secret text) in Jenkins.
2. Linux agent (or any agent with `sh`, **yamllint**, **terraform** on `PATH`).
3. Agent can reach your Git remote and vManage (`main.tf` provider URL).

### Simple (one job)

- **New Item** → `Devops_NAC-Demo-Simple` → **Pipeline**
- Pipeline from SCM → your repo → **Script Path:** `pipelines/simple/Jenkinsfile`
- **Build Now** — runs through apply in one shot.

### Medium (one job)

- **New Item** → `Devops_NAC-Demo-Medium` → **Pipeline**
- **Script Path:** `pipelines/medium/Jenkinsfile`
- Build pauses at **Deploy** until you click **Deploy**.

### Multi (two jobs)

| Job | Script Path | Triggers |
|-----|-------------|----------|
| `Devops_NAC-CI` | `pipelines/multi/Jenkinsfile.ci` | Webhook / poll on push (optional) |
| `Devops_NAC-Deploy` | `pipelines/multi/Jenkinsfile.deploy` | Manual only (recommended) |

Run **CI** first; after it is green, run **Deploy** on the same branch (`*/main`).

## Root `Jenkinsfile`

Default root `Jenkinsfile` matches **medium** so Multibranch jobs can use `Jenkinsfile` without a subpath.
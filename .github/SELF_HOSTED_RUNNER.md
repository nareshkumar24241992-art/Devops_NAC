# Self-hosted GitHub Actions runner

Use the **same machine** as Jenkins (`devops_session_Agent` / lab network) so plan/apply can reach vManage (`10.10.20.90`).

## 1. Register the runner (Linux)

On the agent host:

1. GitHub repo → **Settings → Actions → Runners → New self-hosted runner**
2. Choose **Linux**
3. Run the commands GitHub shows, for example:

```bash
mkdir -p ~/actions-runner && cd ~/actions-runner
curl -o actions-runner-linux-x64-2.321.0.tar.gz -L \
  https://github.com/actions/runner/releases/download/v2.321.0/actions-runner-linux-x64-2.321.0.tar.gz
tar xzf ./actions-runner-linux-x64-2.321.0.tar.gz

./config.sh --url https://github.com/nareshkumar24241992-art/Devops_NAC \
  --token YOUR_ONE_TIME_TOKEN \
  --labels sdwan-nac \
  --name devops-nac-agent

sudo ./svc.sh install
sudo ./svc.sh start
```

Use the **exact** download URL and token from the GitHub UI (version/token change each time).

## 2. Tools on the runner

| Tool | Install |
|------|---------|
| `git` | already present |
| `python3` / `pip` | `sudo apt install python3-pip` |
| `terraform` | [HashiCorp install](https://developer.hashicorp.com/terraform/install) or copy from Jenkins agent |
| `yamllint` | optional on host; workflows run `pip install yamllint` |

Check from the agent:

```bash
terraform version
curl -k -m 5 https://10.10.20.90/
```

## 3. Workflows

All workflows use:

```yaml
runs-on: [self-hosted, Linux, sdwan-nac]
```

Register with label **`sdwan-nac`** as above, or change `runs-on` in `.github/workflows/*.yml` to `self-hosted` only if you skip custom labels.

## 4. Secret

**Settings → Secrets → Actions** → `VMANAGE_PASSWORD`

## 5. Verify

Push to `main` → **Actions** → **06-scm-poll-data** or **02-validate** should show **devops-nac-agent** (or your runner name), not `GitHub-hosted`.
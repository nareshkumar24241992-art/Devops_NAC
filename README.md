# Devops_NAC

Cisco SD-WAN Network as Code demo: YAML intent (`data/sdwan.nac.yaml`) + Terraform (`main.tf`) + Jenkins pipelines.

## Pipeline demos

See **[pipelines/README.md](pipelines/README.md)** for three Jenkins examples:

- **Simple** — one job, linear plan and apply
- **Medium** — validation, artifacts, approval in one job (root `Jenkinsfile` is the same)
- **Multi** — separate CI and deploy jobs

## Prerequisites

- Terraform, yamllint on the Jenkins agent
- Jenkins credential `vmanage-pass`
- Reachable vManage (see `main.tf`)
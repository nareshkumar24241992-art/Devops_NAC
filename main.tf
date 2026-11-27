terraform {
  # Lab: shared state on the self-hosted runner ($0, no HCP org). HCP remote backend: docs/TERRAFORM_STATE_FREE.md
  backend "local" {
    path = "/opt/devops-nac/terraform.tfstate"
  }

  required_providers {
    sdwan = {
      source  = "CiscoDevNet/sdwan"
      version = "~> 0.8.0"
    }
  }
}

provider "sdwan" {
  url      = "https://10.10.20.90"
  username = var.vmanage_username
  password = var.vmanage_password
  insecure = true
}

variable "vmanage_username" { type = string }
variable "vmanage_password" { type = string }

locals {
  feature_profiles = yamldecode(file("${path.module}/data/feature_profiles.nac.yaml"))
}

resource "sdwan_system_feature_profile" "nac_demo_profile" {
  name        = local.feature_profiles.sdwan.feature_profiles[0].name
  description = local.feature_profiles.sdwan.feature_profiles[0].description
}

terraform {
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
  model = yamldecode(file("${path.module}/data/sdwan.nac.yaml"))
}

resource "sdwan_system_feature_profile" "nac_demo_profile" {
  name        = local.model.sdwan.feature_profiles[0].name
  description = local.model.sdwan.feature_profiles[0].description
}

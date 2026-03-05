terraform {
  required_providers {
    hcloud = {
      source  = "hetznercloud/hcloud"
      version = "~> 1.48"
    }
  }
}

variable "hetzner_cloud_token" {
  type      = string
  sensitive = true
}

provider "hcloud" {
  token = var.hetzner_cloud_token
}

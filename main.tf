terraform {
  required_providers {
    ibm = {
      source = "IBM-Cloud/ibm"
      # pin to the latest release listed on registry.terraform.io
    }
  }
}

provider "ibm" {
  region = "ca-tor" # must match the region where you created the VPC
}

variable "security_module" {
  default = "SAAM"
}

resource "random_string" "saam_entity" {
  count = var.security_module == "SAAM" ? 1 : 0
  length           = 16
  special          = true
  override_special = "/@£$"
}

resource "random_string" "sailpoint_ibmcloud_asset" {
  count = var.security_module == "SAILPOINT" ? 1 : 0
  length           = 16
  special          = true
  override_special = "/@£$"
}

resource "random_string" "this" {
  length           = 16
  special          = true
  override_special = "/@£$"
}

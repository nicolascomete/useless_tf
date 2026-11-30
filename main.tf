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

resource "ibm_is_vpc" "test" {
  name = "test-import-vpc"
}


---

## Root files

### `Multi-cloud-mpls/main.tf`
```hcl
terraform {
  required_version = ">= 1.0"

  required_providers {
    aws     = { source = "hashicorp/aws" }
    azurerm = { source = "hashicorp/azurerm" }
    google  = { source = "hashicorp/google" }
    oci     = { source = "oracle/oci" }
  }
}

# Modules - pass variables defined in variables.tf or terraform.tfvars
module "aws_onramp" {
  source = "./aws"
  name   = var.aws_name
  region = var.aws_region
  vpc_cidr = var.aws_vpc_cidr
  vlan   = var.aws_vlan
  bgp_asn = var.aws_bgp_asn
  dx_location = var.aws_dx_location
  provider_name = var.aws_provider_name
  bandwidth = var.aws_bandwidth
}

module "azure_onramp" {
  source = "./azure"
  name   = var.azure_name
  location = var.azure_location
  vnet_cidr = var.azure_vnet_cidr
  vlan   = var.azure_vlan
  bgp_asn = var.azure_bgp_asn
  service_provider_name = var.azure_service_provider_name
  peering_location = var.azure_peering_location
  bandwidth = var.azure_bandwidth
}

module "gcp_onramp" {
  source = "./gcp"
  name   = var.gcp_name
  project = var.gcp_project
  region  = var.gcp_region
  network_cidr = var.gcp_network_cidr
  interconnect_id = var.gcp_interconnect_id
  attachment_type = var.gcp_attachment_type
  vlan   = var.gcp_vlan
  bgp_asn = var.gcp_bgp_asn
  peer_ip = var.gcp_peer_ip
}

module "oci_onramp" {
  source = "./oci"
  name   = var.oci_name
  region = var.oci_region
  compartment_id = var.oci_compartment_id
  vcn_cidr = var.oci_vcn_cidr
  provider_service_id = var.oci_provider_service_id
  vlan   = var.oci_vlan
  bgp_asn = var.oci_bgp_asn
  bandwidth = var.oci_bandwidth
}
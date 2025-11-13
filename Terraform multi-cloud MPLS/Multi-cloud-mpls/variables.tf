# AWS defaults
variable "aws_name" { type = string, default = "aws-onramp" }
variable "aws_region" { type = string, default = "us-east-1" }
variable "aws_vpc_cidr" { type = string, default = "10.10.0.0/16" }
variable "aws_vlan" { type = number, default = 101 }
variable "aws_bgp_asn" { type = number, default = 65010 }
variable "aws_dx_location" { type = string, default = "" }
variable "aws_provider_name" { type = string, default = "" }
variable "aws_bandwidth" { type = string, default = "1Gbps" }

# Azure
variable "azure_name" { type = string, default = "azure-onramp" }
variable "azure_location" { type = string, default = "eastus" }
variable "azure_vnet_cidr" { type = string, default = "10.20.0.0/16" }
variable "azure_vlan" { type = number, default = 102 }
variable "azure_bgp_asn" { type = number, default = 65011 }
variable "azure_service_provider_name" { type = string, default = "" }
variable "azure_peering_location" { type = string, default = "" }
variable "azure_bandwidth" { type = number, default = 1000 }

# GCP
variable "gcp_name" { type = string, default = "gcp-onramp" }
variable "gcp_project" { type = string, default = "" }
variable "gcp_region" { type = string, default = "us-central1" }
variable "gcp_network_cidr" { type = string, default = "10.30.0.0/16" }
variable "gcp_interconnect_id" { type = string, default = "" }
variable "gcp_attachment_type" { type = string, default = "PARTNER" } # PARTNER|DEDICATED
variable "gcp_vlan" { type = number, default = 103 }
variable "gcp_bgp_asn" { type = number, default = 65012 }
variable "gcp_peer_ip" { type = string, default = "" }

# OCI
variable "oci_name" { type = string, default = "oci-onramp" }
variable "oci_region" { type = string, default = "ap-mumbai-1" }
variable "oci_compartment_id" { type = string, default = "" }
variable "oci_vcn_cidr" { type = string, default = "10.40.0.0/16" }
variable "oci_provider_service_id" { type = string, default = "" }
variable "oci_vlan" { type = number, default = 104 }
variable "oci_bgp_asn" { type = number, default = 65013 }
variable "oci_bandwidth" { type = string, default = "1 Gbps" }
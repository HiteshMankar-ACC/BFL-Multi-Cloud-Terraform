variable "name" { type = string }
variable "region" { type = string }
variable "compartment_id" { type = string }
variable "vcn_cidr" { type = string, default = "10.40.0.0/16" }
variable "provider_service_id" { type = string, default = "" }
variable "bandwidth" { type = string, default = "1 Gbps" }
variable "vlan" { type = number }
variable "bgp_asn" { type = number }

variable "name" { type = string }
variable "region" { type = string }
variable "vpc_cidr" { type = string, default = "10.10.0.0/16" }
variable "bandwidth" { type = string, default = "1Gbps" }
variable "dx_location" { type = string, default = "" }
variable "provider_name" { type = string, default = "" }
variable "vlan" { type = number }
variable "bgp_asn" { type = number }

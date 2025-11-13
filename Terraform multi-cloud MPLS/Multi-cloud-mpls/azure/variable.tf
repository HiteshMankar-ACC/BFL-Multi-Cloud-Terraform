variable "name" { type = string }
variable "location" { type = string }
variable "vnet_cidr" { type = string, default = "10.20.0.0/16" }
variable "service_provider_name" { type = string, default = "" }
variable "peering_location" { type = string, default = "" }
variable "bandwidth" { type = number, default = 1000 }
variable "vlan" { type = number }
variable "bgp_asn" { type = number }
variable "primary_peer_prefix" { type = string, default = "" }
variable "secondary_peer_prefix" { type = string, default = "" }

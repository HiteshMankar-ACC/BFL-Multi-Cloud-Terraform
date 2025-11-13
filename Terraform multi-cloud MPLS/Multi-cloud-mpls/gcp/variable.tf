variable "name" { type = string }
variable "project" { type = string }
variable "region" { type = string }
variable "network_cidr" { type = string, default = "10.30.0.0/16" }
variable "interconnect_id" { type = string, default = "" }
variable "attachment_type" { type = string, default = "PARTNER" }
variable "vlan" { type = number }
variable "bgp_asn" { type = number }
variable "peer_ip" { type = string, default = "" }

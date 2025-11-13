provider "oci" {
  region = var.region
}

resource "oci_core_virtual_network" "vcn" {
  cidr_block     = var.vcn_cidr
  compartment_id = var.compartment_id
  display_name   = "${var.name}-vcn"
}

resource "oci_core_subnet" "subnet" {
  compartment_id = var.compartment_id
  vcn_id         = oci_core_virtual_network.vcn.id
  cidr_block     = cidrsubnet(var.vcn_cidr, 8, 0)
  display_name   = "${var.name}-subnet"
}
# Virtual circuit placeholder for OCI FastConnect.
# Real deployments require provider_service_id and cross_connect_mappings or provider integration.

resource "oci_core_virtual_circuit" "vc" {
  compartment_id       = var.compartment_id
  bandwidth_shape_name = var.bandwidth
  display_name         = "vc-${var.name}"
  provider_service_id  = var.provider_service_id
  # cross_connect_mappings = [...]  # provider-specific
}

output "bgp_info" {
  value = {
    vlan = var.vlan
    bgp_asn = var.bgp_asn
    virtual_circuit_id = try(oci_core_virtual_circuit.vc.id, "")
  }
}

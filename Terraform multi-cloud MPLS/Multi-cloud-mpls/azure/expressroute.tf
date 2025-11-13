resource "azurerm_express_route_circuit" "erc" {
  name                = "erc-${var.name}"
  resource_group_name = azurerm_resource_group.rg.name
  location            = var.location
  service_provider_name = var.service_provider_name
  peering_location    = var.peering_location
  bandwidth_in_mbps   = var.bandwidth

  sku {
    tier   = "Standard"
    family = "MeteredData"
  }

  tags = { Name = "${var.name}-erc" }
}

resource "azurerm_express_route_circuit_peering" "private" {
  express_route_circuit_name = azurerm_express_route_circuit.erc.name
  resource_group_name        = azurerm_resource_group.rg.name
  peering_type               = "AzurePrivatePeering"
  vlan_id                    = var.vlan
  peer_asn                   = var.bgp_asn
  primary_peer_address_prefix = var.primary_peer_prefix
  secondary_peer_address_prefix = var.secondary_peer_prefix
}
 
output "bgp_info" {
  value = {
    vlan = try(azurerm_express_route_circuit_peering.private.vlan_id, null)
    peer_asn = try(azurerm_express_route_circuit_peering.private.peer_asn, null)
    primary_prefix = try(azurerm_express_route_circuit_peering.private.primary_peer_address_prefix, "")
    secondary_prefix = try(azurerm_express_route_circuit_peering.private.secondary_peer_address_prefix, "")
    circuit_id = try(azurerm_express_route_circuit.erc.id, "")
  }
}

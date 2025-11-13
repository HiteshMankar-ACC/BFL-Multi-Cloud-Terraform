# Direct Connect connection and Private VIF
# NOTE: In many setups, the carrier will create a hosted connection and you create a private VIF.
# This resource is illustrative and may require a pre-existing connection ID or hosted provider.

resource "aws_dx_connection" "dx" {
  name          = "dx-${var.name}"
  bandwidth     = var.bandwidth
  location      = var.dx_location
  provider_name = var.provider_name
  tags = { Name = "${var.name}-dx" }
}

resource "aws_dx_private_virtual_interface" "pvif" {
  connection_id  = aws_dx_connection.dx.id
  name           = "pvif-${var.name}"
  vlan           = var.vlan
  bgp_asn        = var.bgp_asn
  address_family = "ipv4"

  # If you have fixed addresses, set amazon_address/customer_address.
  # amazon_address   = "169.254.x.y"
  # customer_address = "169.254.x.z"
  mtu = 1500

  tags = { Name = "${var.name}-dx-vif" }
}

output "bgp_info" {
  value = {
    vlan = try(aws_dx_private_virtual_interface.pvif.vlan, null)
    bgp_asn = try(aws_dx_private_virtual_interface.pvif.bgp_asn, null)
    amazon_address = try(aws_dx_private_virtual_interface.pvif.amazon_address, "")
    customer_address = try(aws_dx_private_virtual_interface.pvif.customer_address, "")
    connection_id = try(aws_dx_connection.dx.id, "")
  }
}

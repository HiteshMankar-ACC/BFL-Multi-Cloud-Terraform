output "aws_bgp" {
  value = module.aws_onramp.bgp_info
}

output "azure_bgp" {
  value = module.azure_onramp.bgp_info
}

output "gcp_bgp" {
  value = module.gcp_onramp.bgp_info
}

output "oci_bgp" {
  value = module.oci_onramp.bgp_info
}
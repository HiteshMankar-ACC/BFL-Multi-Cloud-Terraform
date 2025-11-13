# AWS
aws_name = "aws-onramp"
aws_region = "us-east-1"
aws_vpc_cidr = "10.10.0.0/16"
aws_vlan = 101
aws_bgp_asn = 65010
aws_dx_location = "EqSV5"
aws_provider_name = "MyCarrier"
aws_bandwidth = "1Gbps"

# Azure
azure_name = "azure-onramp"
azure_location = "eastus"
azure_vnet_cidr = "10.20.0.0/16"
azure_vlan = 102
azure_bgp_asn = 65011
azure_service_provider_name = "MyCarrier"
azure_peering_location = "PeeringLocationName"
azure_bandwidth = 1000

# GCP
gcp_name = "gcp-onramp"
gcp_project = "my-gcp-project"
gcp_region = "us-central1"
gcp_network_cidr = "10.30.0.0/16"
gcp_interconnect_id = ""          # fill if DEDICATED
gcp_attachment_type = "PARTNER"
gcp_vlan = 103
gcp_bgp_asn = 65012
gcp_peer_ip = ""                  # carrier may provide later

# OCI
oci_name = "oci-onramp"
oci_region = "ap-mumbai-1"
oci_compartment_id = ""           # fill
oci_vcn_cidr = "10.40.0.0/16"
oci_provider_service_id = ""      # carrier-provided
oci_vlan = 104
oci_bgp_asn = 65013
oci_bandwidth = "1 Gbps"

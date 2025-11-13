# Terraform multi-cloud MPLS (AWS, Azure, GCP, OCI)

This repository provisions cloud-side on-ramps for an MPLS multi-cloud design:
- AWS Direct Connect
- Azure ExpressRoute
- GCP Interconnect Attachment (Partner/Dedicated)
- OCI FastConnect

Important:
- Cloud-side resources only. Carrier must provision physical circuit and give VLANs/peer IPs/provider IDs.
- Configure provider credentials via environment variables or your usual secure method.
- Use remote state for production.

Usage:
```bash
cd Multi-cloud-mpls
terraform init
terraform plan -var-file="terraform.tfvars"
terraform apply -var-file="terraform.tfvars"

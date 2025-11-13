resource "google_compute_interconnect_attachment" "attachment" {
  name           = "ica-${var.name}"
  region         = var.region
  interconnect   = var.interconnect_id
  type           = var.attachment_type
  vlan_tag_8021q = var.vlan
}
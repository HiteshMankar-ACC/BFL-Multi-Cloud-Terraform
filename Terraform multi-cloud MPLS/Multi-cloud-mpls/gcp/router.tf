resource "google_compute_router" "router" {
  name    = "router-${var.name}"
  network = google_compute_network.vpc.self_link
  region  = var.region
}

resource "google_compute_router_interface" "iface" {
  name   = "if-${var.name}"
  router = google_compute_router.router.name
  region = var.region
  linked_interconnect_attachment = google_compute_interconnect_attachment.attachment.id
}

resource "google_compute_router_peer" "peer" {
  name            = "peer-${var.name}"
  router          = google_compute_router.router.name
  region          = var.region
  interface       = google_compute_router_interface.iface.name
  peer_ip_address = var.peer_ip
  peer_asn        = var.bgp_asn
}

output "bgp_info" {
  value = {
    vlan = try(google_compute_interconnect_attachment.attachment.vlan_tag_8021q, null)
    peer_asn = try(google_compute_router_peer.peer.peer_asn, null)
    peer_ip = try(google_compute_router_peer.peer.peer_ip_address, "")
    attachment_id = try(google_compute_interconnect_attachment.attachment.id, "")
  }
}

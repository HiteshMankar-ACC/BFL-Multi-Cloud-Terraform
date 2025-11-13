provider "google" {
  project = var.project
  region  = var.region
}

resource "google_compute_network" "vpc" {
  name                    = "${var.name}-vpc"
  auto_create_subnetworks = false
}

resource "google_compute_subnetwork" "subnet" {
  name          = "${var.name}-subnet"
  ip_cidr_range = cidrsubnet(var.network_cidr, 8, 0)
  region        = var.region
  network       = google_compute_network.vpc.self_link
}

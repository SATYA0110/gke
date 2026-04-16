resource "google_compute_network" "vpc_network" {
  name                    = "custom-vpc"
  auto_create_subnetworks = false
}

resource "google_compute_subnetwork" "public_subnet" {
  name          = "custom-subnetwork"
  ip_cidr_range = "10.0.0.0/16"
  region        = var.region
  network       = google_compute_network.vpc_network.id
}

resource "google_compute_firewall" "inbound" {
  name    = "inbound"
  network = google_compute_network.vpc_network.id


  allow {
    protocol = "all"
  }
  source_ranges = ["10.0.0.0/16"]

}

resource "google_compute_firewall" "outbound" {
  name    = "outbound"
  network = google_compute_network.vpc_network.id


  allow {
    protocol = "icmp"
  }

  allow {
    protocol = "tcp"
    ports    = ["22", "3389"]
  }
  source_ranges = ["0.0.0.0/0"]
}

resource "google_compute_firewall" "allow-gke" {
  name    = "allow-gke"
  network = google_compute_network.vpc_network.id

  allow {
    protocol = "tcp"
    ports    = ["443", "10250", "15017"]
  }
  source_ranges = ["0.0.0.0/0"]
}

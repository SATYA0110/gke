resource "google_container_cluster" "gke" {
  name     = "terraform-gke"
  project  = var.project
  location = var.region

  network                  = google_compute_network.vpc_network.id
  subnetwork               = google_compute_subnetwork.public_subnet.id
  deletion_protection      = false
  remove_default_node_pool = true
  initial_node_count       = 1

}


resource "google_container_node_pool" "primary_preemptible_node" {
  name          = "node-pool"
  project       = var.project
  cluster       = google_container_cluster.gke.name
  location      = google_container_cluster.gke.location
  version       = var.K8version
  node_locations = ["us-central1-a"]
  node_count    = var.node_count

  node_config {
    image_type   = "COS_CONTAINERD"
    disk_size_gb = "10"
    disk_type    = "pd-standard"
    machine_type = "e2-medium"
  }
  autoscaling {
    min_node_count = 1
    max_node_count = 2
  }

  management {
    auto_repair  = true
    auto_upgrade = true
  }

}
provider "google" {
  project     = var.project
  region      = var.region
  zone        = var.zone
  credentials = "./key.json"

}

terraform {
  backend "gcs" {
    bucket      = "gke-statetf"
    prefix      = "terraform/state"
    credentials = "./key.json"
  }
}
terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "7.28.0"
    }

  }
}
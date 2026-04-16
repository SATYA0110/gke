variable "project" {
  description = "this is gcp project id"
  type        = string
  default     = "satyaproject-487714"
}

variable "region" {
  description = "this is region for project"
  type        = string
  default     = "us-central1"
}

variable "zone" {
  description = "this is the zone for project"
  type        = string
  default     = "us-cental1-a"
}

variable "K8version" {
  description = "this is ku8 version"
  type        = string
  default     = "1.31.6-gke.1200000"
}

variable "node_count" {
  description = "no of node node_count"
  type        = number
  default     = 1
}
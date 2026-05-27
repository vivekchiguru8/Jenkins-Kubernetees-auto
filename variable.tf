variable "gcp_project_id" {
  description = "this is gcp project"
  type        = string
  default = "project-8f3b3c8e-4647-4878-8b5"
}

variable "region" {
  description = "this is gcp region"
  type        = string
  default = "us-central1"
}

variable "zone" {
  description = "this is gcp zone"
  type        = string
  default = "us-central1-a"
}

variable "k8-version" {
  description = "this is gke version"
  type        = string
  default = "1.31.5-gke.1819000"
}

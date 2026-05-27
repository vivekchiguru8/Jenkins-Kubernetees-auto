terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 7.0"
    }
  }
}

provider "google" {
  project = "project-8f3b3c8e-4647-4878-8b5"  
  region  = "us-central1"
  zone    = "us-central1-a"
}
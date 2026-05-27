resource "google_compute_network" "vpc_1" {
  name                    = "vpc-1"
  auto_create_subnetworks = false
}

resource "google_compute_subnetwork" "subnet_1" {
  name          = "subnet-1"
  ip_cidr_range = "10.0.1.0/24"
  region        = var.region
  network       = google_compute_network.vpc_1.id  # Fixed: vpc_1 not custom_subnetwork
}

resource "google_compute_firewall" "allow-internal" {
  name    = "internal-firewall"
  network = google_compute_network.vpc_1.id  # Fixed: vpc_1 not custom_network

  allow {
    protocol = "all"
  }

  source_ranges = ["10.0.1.0/24"]
}

resource "google_compute_firewall" "allow-external" {
  name    = "external-firewall"  # Fixed typo: externalternal -> external
  network = google_compute_network.vpc_1.id  # Fixed: vpc_1 not custom_network

  allow {
    protocol = "icmp"
  }
  allow {
    protocol = "tcp"
    ports = ["22","3389"]
  }  
  
  source_ranges = ["0.0.0.0/0"]
}

# firewall rule for gke cluster
resource "google_compute_firewall" "allow-gke" {
  name    = "gke-firewall"
  network = google_compute_network.vpc_1.id  # Fixed: vpc_1 not custom_network

  allow {
    protocol = "tcp"
    ports = ["443","10250","15017"]
  }  
  
  source_ranges = ["0.0.0.0/0"]
}

# GKE cluster
resource "google_container_cluster" "primary" {
  name     = "my-gke-cluster"
  location = "var.region"
  network    = google_compute_network.vpc_1.id  # Fixed: vpc_1 not custom_network
  subnetwork = google_compute_subnetwork.subnet_1.id  # Fixed: subnetwork not subnet, subnet_1 not custom_subnetwork
  deletion_protection = false
  remove_default_node_pool = true
  initial_node_count       = 1
}

resource "google_container_node_pool" "primary_preemptible_nodes" {
  name       = "my-node-pool"
  location   = "var.region"
  cluster    = google_container_cluster.primary.name
  node_count = 1

  node_config {
    disk_size_gb = 15  # Fixed: number not string
    disk_type    = "pd-standard"
    preemptible  = true
    machine_type = "e2-medium"
    image_type   = "UBUNTU_CONTAINERD" 
  }
}
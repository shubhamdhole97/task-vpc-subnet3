# VPC
resource "google_compute_network" "my_vpc" {
  name                    = var.vpc_name
  auto_create_subnetworks = false
}

# Subnets
resource "google_compute_subnetwork" "subnets" {
  for_each      = { for s in var.subnets : s.name => s }
  name          = each.value.name
  ip_cidr_range = each.value.cidr
  region        = each.value.region
  network       = google_compute_network.my_vpc.id
}

# Firewall: Allow HTTP/HTTPS to Web Subnet
resource "google_compute_firewall" "web_firewall" {
  name    = "allow-web"
  network = google_compute_network.my_vpc.name

  allow {
    protocol = "tcp"
    ports    = ["80", "443"]
  }

  source_ranges = ["0.0.0.0/0"] # Public internet
  target_tags   = ["web-server"]
}

# Firewall: Allow Web → Auth
resource "google_compute_firewall" "web_to_auth" {
  name    = "allow-web-to-auth"
  network = google_compute_network.my_vpc.name

  allow {
    protocol = "tcp"
    ports    = ["8080"]
  }

  source_ranges = [lookup({ for s in var.subnets : s.name => s.cidr }, "web-subnet")]
  target_tags   = ["auth-server"]
}

# Firewall: Allow Auth → App/DB
resource "google_compute_firewall" "auth_to_app" {
  name    = "allow-auth-to-app"
  network = google_compute_network.my_vpc.name

  allow {
    protocol = "tcp"
    ports    = ["3306"]
  }

  source_ranges = [lookup({ for s in var.subnets : s.name => s.cidr }, "auth-subnet")]
  target_tags   = ["app-server"]
}

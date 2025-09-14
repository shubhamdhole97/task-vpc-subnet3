output "vpc_name" {
  value = google_compute_network.my_vpc.name
}

output "subnet_names" {
  value = [for s in google_compute_subnetwork.subnets : s.name]
}

output "firewall_rules" {
  value = [
    google_compute_firewall.web_firewall.name,
    google_compute_firewall.web_to_auth.name,
    google_compute_firewall.auth_to_app.name
  ]
}

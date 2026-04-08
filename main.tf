# Sanitized Terraform Configuration for Private GKE Cluster
# Focus: Zero-Trust Network Architecture

resource "google_container_cluster" "enterprise_primary" {
  name     = "dite-secure-cluster-01"
  location = var.region

  # Remove default node pool to enforce custom, hardened nodes
  remove_default_node_pool = true
  initial_node_count       = 1

  # Network Security: Private Cluster Configuration
  private_cluster_config {
    enable_private_nodes    = true
    enable_private_endpoint = false
    master_ipv4_cidr_block  = "172.16.0.0/28"
  }

  # Network Policies for strict pod-to-pod communication
  network_policy {
    enabled  = true
    provider = "CALICO"
  }

  master_authorized_networks_config {
    cidr_blocks {
      cidr_block   = var.corporate_vpn_cidr
      display_name = "Corporate VPN Access Only"
    }
  }
}

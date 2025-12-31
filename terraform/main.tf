terraform {
  required_providers {
    kind = {
      source = "tehcyx/kind"
      version = "0.4.0"
    }
  }
}

provider "kind" {}

resource "kind_cluster" "devsecops" {
  name = "devsecops-cluster"
  wait_for_ready = true

  kind_config {
    kind = "Cluster"
    api_version = "kind.x-k8s.io/v1alpha4"
    
    node {
      role = "control-plane"
      
      # Port mappings for accessing services from localhost
      extra_port_mappings {
        container_port = 30000
        host_port      = 30000 # Jenkins
      }
      extra_port_mappings {
        container_port = 30001
        host_port      = 30001 # ArgoCD
      }
      extra_port_mappings {
        container_port = 30002
        host_port      = 30002 # SonarQube
      }
      extra_port_mappings {
        container_port = 30003
        host_port      = 30003 # App
      }
      extra_port_mappings {
        container_port = 30004
        host_port      = 30004 # Grafana
      }
      extra_port_mappings {
        container_port = 30005
        host_port      = 30005 # Prometheus
      }
    }
  }
}

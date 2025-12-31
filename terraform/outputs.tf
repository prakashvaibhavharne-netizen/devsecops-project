output "kubeconfig" {
  value = kind_cluster.devsecops.kubeconfig
}

output "cluster_name" {
  value = kind_cluster.devsecops.name
}

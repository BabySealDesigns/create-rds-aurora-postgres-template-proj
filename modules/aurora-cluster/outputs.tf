### Cluster Output Variables

output "cluster_arns" {
  description = "The Cluster ARNs for clusters created"
  value       = [for cluster in module.aurora_cluster : cluster.cluster_arn]
}

output "cluster_ids" {
  description = "The Cluster IDs for clusters created"
  value       = [for cluster in module.aurora_cluster : cluster.cluster_id]
}

output "cluster_resource_ids" {
  description = "The Cluster IDs for clusters created"
  value       = [for cluster in module.aurora_cluster : cluster.cluster_resource_id]
}
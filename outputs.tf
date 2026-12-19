output "alb_dns_name" {
  description = "Open this URL in a browser to see the dashboard"
  value       = "http://${module.alb.dns_name}"
}

output "ecr_repository_urls" {
  value = module.ecr.repository_urls
}

output "ecs_cluster_name" {
  value = module.ecs.cluster_name
}

output "ecs_service_names" {
  value = module.ecs.service_names
}

output "rds_endpoint" {
  value = module.database.endpoint
}

output "redis_primary_endpoint" {
  value = module.cache.primary_endpoint
}

output "sqs_queue_url" {
  value = module.messaging.queue_url
}

output "assets_bucket" {
  value = module.storage.assets_bucket_name
}

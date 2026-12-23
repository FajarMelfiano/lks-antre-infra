resource "aws_elasticache_subnet_group" "this" {
  name       = "${var.prefix}-redis-subnet-group"
  subnet_ids = var.data_subnet_ids
}

resource "aws_elasticache_replication_group" "this" {
  replication_group_id       = "${var.prefix}-redis"
  description                = "Antre queue counters and current ticket cache"
  engine                     = "redis"
  engine_version             = "7.1"
  node_type                  = "cache.t3.micro"
  num_cache_clusters         = 1
  port                       = 6379
  parameter_group_name       = "default.redis7"
  subnet_group_name          = aws_elasticache_subnet_group.this.name
  security_group_ids         = [var.redis_sg_id]
  at_rest_encryption_enabled = true
  transit_encryption_enabled = false
  # TODO: Set automatic_failover_enabled appropriately for num_cache_clusters = 1 (see Section 4.5)
  automatic_failover_enabled = false
  tags                       = { Name = "${var.prefix}-redis" }
}

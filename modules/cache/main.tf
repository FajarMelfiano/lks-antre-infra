resource "aws_elasticache_subnet_group" "this" {
  # TODO: Configure ElastiCache subnet group (name, subnet_ids = var.data_subnet_ids) (see Section 4.5)

  tags = { Name = "${var.prefix}-redis-subnet-group" }
}

resource "aws_elasticache_replication_group" "this" {
  # TODO: Configure Redis OSS 7.1 replication group (replication_group_id, description, engine,
  #       engine_version, node_type, num_cache_clusters, port, parameter_group_name,
  #       subnet_group_name, security_group_ids, encryption, automatic_failover_enabled = false) (see Section 4.5)

  tags = { Name = "${var.prefix}-redis" }
}

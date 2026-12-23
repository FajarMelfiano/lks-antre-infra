resource "aws_elasticache_subnet_group" "this" {
  # TODO: Configure ElastiCache subnet group using var.data_subnet_ids (see Section 4.5)
}

resource "aws_elasticache_replication_group" "this" {
  # TODO: Configure Redis OSS 7.1 replication group (cache.t3.micro, 1 node, port 6379,
  #       at-rest encryption enabled, failover disabled for single-node) (see Section 4.5)
}

resource "aws_dynamodb_table" "notifications" {
  # TODO: Configure DynamoDB table "${var.prefix}-notifications" (name, billing_mode, table_class,
  #       hash_key, range_key, attribute blocks, ttl, point_in_time_recovery) (see Section 4.6)

  tags = { Name = "${var.prefix}-notifications" }
}

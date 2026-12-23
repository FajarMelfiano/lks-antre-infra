resource "aws_dynamodb_table" "notifications" {
  # TODO: Configure DynamoDB table "${var.prefix}-notifications" with PAY_PER_REQUEST,
  #       hash_key + range_key + both attribute definitions, TTL, and PITR (see Section 4.6)
}

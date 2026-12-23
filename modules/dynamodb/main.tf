resource "aws_dynamodb_table" "notifications" {
  name         = "${var.prefix}-notifications"
  billing_mode = "PAY_PER_REQUEST"
  table_class  = "STANDARD"
  hash_key     = "ticket_id"
  range_key    = "event_at"

  attribute {
    name = "ticket_id"
    type = "S"
  }

  # TODO: Add attribute definition for range_key "event_at" (type = "S") (see Section 4.6)

  ttl {
    attribute_name = "expires_at"
    enabled        = true
  }

  point_in_time_recovery {
    enabled = true
  }

  tags = { Name = "${var.prefix}-notifications" }
}

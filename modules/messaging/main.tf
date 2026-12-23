resource "aws_sqs_queue" "dlq" {
  # TODO: Configure Dead Letter Queue "${var.prefix}-ticket-events-dlq"
  #       (name, message_retention_seconds = 604800, sqs_managed_sse_enabled = true) (see Section 4.7)

  tags = { Name = "${var.prefix}-ticket-events-dlq" }
}

resource "aws_sqs_queue" "main" {
  # TODO: Configure main queue "${var.prefix}-ticket-events" (name, visibility_timeout_seconds,
  #       message_retention_seconds, receive_wait_time_seconds, sqs_managed_sse_enabled,
  #       redrive_policy -> aws_sqs_queue.dlq.arn) (see Section 4.7)

  tags = { Name = "${var.prefix}-ticket-events" }
}

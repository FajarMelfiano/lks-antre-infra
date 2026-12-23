resource "aws_sqs_queue" "dlq" {
  # TODO: Configure Dead Letter Queue "${var.prefix}-ticket-events-dlq"
  #       with 7-day retention and SQS-managed SSE (see Section 4.7)
}

resource "aws_sqs_queue" "main" {
  # TODO: Configure main queue "${var.prefix}-ticket-events" with visibility_timeout_seconds,
  #       message_retention_seconds, long polling (20s), SSE, and redrive_policy -> dlq.arn (see Section 4.7)
}

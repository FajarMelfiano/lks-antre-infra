resource "aws_sqs_queue" "dlq" {
  name                      = "${var.prefix}-ticket-events-dlq"
  message_retention_seconds = 604800 # 7 days
  sqs_managed_sse_enabled   = true
  tags                      = { Name = "${var.prefix}-ticket-events-dlq" }
}

resource "aws_sqs_queue" "main" {
  name                       = "${var.prefix}-ticket-events"
  visibility_timeout_seconds = 60
  message_retention_seconds  = 172800 # 2 days
  receive_wait_time_seconds  = 20
  sqs_managed_sse_enabled    = true
  redrive_policy = jsonencode({
    deadLetterTargetArn = aws_sqs_queue.dlq.arn # TODO: verify ARN vs URL in Section 4.7
    maxReceiveCount     = 3
  })
  tags = { Name = "${var.prefix}-ticket-events" }
}

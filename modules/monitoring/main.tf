resource "aws_sns_topic" "alerts" {
  # TODO: Create SNS topic "${var.prefix}-alerts" (see Section 4.13)

  tags = { Name = "${var.prefix}-alerts" }
}

resource "aws_sns_topic_subscription" "email" {
  # TODO: Subscribe var.alert_email to aws_sns_topic.alerts.arn (see Section 4.13)
}

resource "aws_cloudwatch_metric_alarm" "dlq_not_empty" {
  # TODO: Create alarm "${var.prefix}-dlq-not-empty" when ApproximateNumberOfMessagesVisible >= 1
  #       (1 period of 60 seconds) and notify aws_sns_topic.alerts.arn (see Section 4.13)

  tags = { Name = "${var.prefix}-dlq-not-empty" }
}

resource "aws_cloudwatch_metric_alarm" "alb_5xx" {
  # TODO: Create alarm "${var.prefix}-alb-5xx" when HTTPCode_Target_5XX_Count > 10 in 300s (see Section 4.13)

  tags = { Name = "${var.prefix}-alb-5xx" }
}

resource "aws_cloudwatch_metric_alarm" "api_cpu_high" {
  # TODO: Create alarm "${var.prefix}-queue-api-cpu-high" when CPUUtilization > 80% for 3x60s (see Section 4.13)

  tags = { Name = "${var.prefix}-queue-api-cpu-high" }
}

resource "aws_sns_topic" "alerts" {
  name = "${var.prefix}-alerts"
  tags = { Name = "${var.prefix}-alerts" }
}

resource "aws_sns_topic_subscription" "email" {
  topic_arn = aws_sns_topic.alerts.arn
  protocol  = "email"
  endpoint  = var.alert_email
}

# TODO: Create the alarm "${var.prefix}-dlq-not-empty": it must go to ALARM as soon as
#       at least one message is visible in the dead-letter queue (1 period of 60 seconds)
#       and notify aws_sns_topic.alerts.arn (see Section 4.13).

resource "aws_cloudwatch_metric_alarm" "alb_5xx" {
  alarm_name          = "${var.prefix}-alb-5xx"
  alarm_description   = "Targets returned more than 10 HTTP 5XX in 5 minutes"
  namespace           = "AWS/ApplicationELB"
  metric_name         = "HTTPCode_Target_5XX_Count"
  dimensions          = { LoadBalancer = var.alb_arn_suffix }
  statistic           = "Sum"
  period              = 300
  evaluation_periods  = 1
  threshold           = 10
  comparison_operator = "GreaterThanThreshold"
  treat_missing_data  = "notBreaching"
  alarm_actions       = [aws_sns_topic.alerts.arn]
  tags                = { Name = "${var.prefix}-alb-5xx" }
}

resource "aws_cloudwatch_metric_alarm" "api_cpu_high" {
  alarm_name          = "${var.prefix}-queue-api-cpu-high"
  alarm_description   = "queue-api average CPU above 80% for 3 minutes"
  namespace           = "AWS/ECS"
  metric_name         = "CPUUtilization"
  dimensions          = { ClusterName = var.cluster_name, ServiceName = var.api_service }
  statistic           = "Average"
  period              = 60
  evaluation_periods  = 3
  threshold           = 80
  comparison_operator = "GreaterThanThreshold"
  alarm_actions       = [aws_sns_topic.alerts.arn]
  tags                = { Name = "${var.prefix}-queue-api-cpu-high" }
}

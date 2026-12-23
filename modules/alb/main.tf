resource "aws_lb" "this" {
  # TODO: Configure internet-facing Application Load Balancer (name, internal, load_balancer_type,
  #       security_groups, subnets, access_logs prefix "alb-logs") (see Section 4.11)

  tags = { Name = "${var.prefix}-alb" }
}

resource "aws_lb_target_group" "this" {
  for_each = var.services

  # TODO: Configure target group (name, port, protocol HTTP, target_type "ip", vpc_id,
  #       deregistration_delay, and /health check) (see Section 4.11)

  tags = { Name = "${var.prefix}-tg-${each.key}" }
}

resource "aws_lb_listener" "http" {
  # TODO: Configure HTTP port 80 listener on aws_lb.this forwarding default traffic to frontend (see Section 4.11)

  tags = { Name = "${var.prefix}-http-listener" }
}

resource "aws_lb_listener_rule" "notifier" {
  # TODO: Configure listener rule (priority 20) forwarding /api/notify/* to notifier (see Section 4.11)

  tags = { Name = "${var.prefix}-notifier-rule" }
}

resource "aws_lb_listener_rule" "api" {
  # TODO: Configure listener rule (priority 10) forwarding /api/* to queue-api (see Section 4.11)

  tags = { Name = "${var.prefix}-api-rule" }
}

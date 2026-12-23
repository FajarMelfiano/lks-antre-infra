resource "aws_lb" "this" {
  # TODO: Configure internet-facing Application Load Balancer, security group,
  #       public subnets, access_logs (prefix "alb-logs"), and Name tag (see Section 4.11)
}

resource "aws_lb_target_group" "this" {
  for_each = var.services

  # TODO: Configure target group (port, HTTP, target_type = "ip", vpc_id,
  #       deregistration_delay, and /health check settings) (see Section 4.11)
}

resource "aws_lb_listener" "http" {
  # TODO: Configure HTTP port 80 listener on aws_lb.this with default forward action
  #       to the frontend target group (see Section 4.11)
}

resource "aws_lb_listener_rule" "notifier" {
  # TODO: Configure listener rule (priority 20) forwarding /api/notify/* to notifier (see Section 4.11)
}

resource "aws_lb_listener_rule" "api" {
  # TODO: Configure listener rule (priority 10) forwarding /api/* to queue-api (see Section 4.11)
}

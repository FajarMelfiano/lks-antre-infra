resource "aws_lb" "this" {
  name               = "${var.prefix}-alb"
  internal           = false
  load_balancer_type = "application"
  security_groups    = [var.alb_sg_id]
  subnets            = var.public_subnet_ids

  # TODO: Enable access_logs to var.log_bucket with prefix "alb-logs" (see Section 4.11)

  tags = { Name = "${var.prefix}-alb" }
}

resource "aws_lb_target_group" "this" {
  for_each             = var.services
  name                 = "${var.prefix}-tg-${each.key}"
  port                 = each.value.port
  protocol             = "HTTP"
  target_type          = "ip"
  vpc_id               = var.vpc_id
  deregistration_delay = 30

  health_check {
    path                = "/health" # TODO: verify health check settings per Section 4.11
    matcher             = "200"
    interval            = 15
    timeout             = 5
    healthy_threshold   = 2
    unhealthy_threshold = 3
  }

  tags = { Name = "${var.prefix}-tg-${each.key}" }
}

resource "aws_lb_listener" "http" {
  load_balancer_arn = aws_lb.this.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.this["frontend"].arn
  }
}

resource "aws_lb_listener_rule" "notifier" {
  listener_arn = aws_lb_listener.http.arn
  priority     = 20 # TODO: verify priority & path_pattern in Section 4.11
  action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.this["notifier"].arn
  }
  condition {
    path_pattern {
      values = ["/api/notify/*"]
    }
  }
}

resource "aws_lb_listener_rule" "api" {
  listener_arn = aws_lb_listener.http.arn
  priority     = 10
  action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.this["queue-api"].arn
  }
  condition {
    path_pattern {
      values = ["/api/*"]
    }
  }
}

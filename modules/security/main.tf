resource "aws_security_group" "alb" {
  # TODO: Create ALB security group (name = "${var.prefix}-alb-sg", description, vpc_id = var.vpc_id) (see Section 4.3)

  tags = { Name = "${var.prefix}-alb-sg" }
}

resource "aws_vpc_security_group_ingress_rule" "alb_http" {
  # TODO: Allow TCP port 80 from 0.0.0.0/0 to aws_security_group.alb.id (see Section 4.3)

  tags = { Name = "${var.prefix}-alb-http-in" }
}

resource "aws_vpc_security_group_egress_rule" "alb_all" {
  # TODO: Allow all outbound traffic from aws_security_group.alb.id (see Section 4.3)

  tags = { Name = "${var.prefix}-alb-all-out" }
}

resource "aws_security_group" "ecs" {
  # TODO: Create ECS security group (name = "${var.prefix}-ecs-sg", description, vpc_id = var.vpc_id) (see Section 4.3)

  tags = { Name = "${var.prefix}-ecs-sg" }
}

resource "aws_vpc_security_group_ingress_rule" "ecs_from_alb" {
  for_each = toset([for p in var.app_ports : tostring(p)])

  # TODO: Allow var.app_ports from aws_security_group.alb.id to aws_security_group.ecs.id (see Section 4.3)

  tags = { Name = "${var.prefix}-ecs-from-alb-${each.key}" }
}

resource "aws_vpc_security_group_egress_rule" "ecs_all" {
  # TODO: Allow all outbound traffic from aws_security_group.ecs.id (see Section 4.3)

  tags = { Name = "${var.prefix}-ecs-all-out" }
}

resource "aws_security_group" "rds" {
  # TODO: Create RDS security group (name = "${var.prefix}-rds-sg", description, vpc_id = var.vpc_id) (see Section 4.3)

  tags = { Name = "${var.prefix}-rds-sg" }
}

resource "aws_vpc_security_group_ingress_rule" "rds_from_ecs" {
  # TODO: Allow PostgreSQL TCP port 5432 from aws_security_group.ecs.id to aws_security_group.rds.id (see Section 4.3)

  tags = { Name = "${var.prefix}-rds-from-ecs" }
}

resource "aws_security_group" "redis" {
  # TODO: Create Redis security group (name = "${var.prefix}-redis-sg", description, vpc_id = var.vpc_id) (see Section 4.3)

  tags = { Name = "${var.prefix}-redis-sg" }
}

resource "aws_vpc_security_group_ingress_rule" "redis_from_ecs" {
  # TODO: Allow Redis TCP port 6379 from aws_security_group.ecs.id to aws_security_group.redis.id (see Section 4.3)

  tags = { Name = "${var.prefix}-redis-from-ecs" }
}

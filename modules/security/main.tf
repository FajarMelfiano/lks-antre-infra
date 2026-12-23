resource "aws_security_group" "alb" {
  # TODO: Create ALB security group "${var.prefix}-alb-sg" in var.vpc_id (see Section 4.3)
}

resource "aws_vpc_security_group_ingress_rule" "alb_http" {
  # TODO: Allow TCP port 80 from 0.0.0.0/0 to ALB SG (see Section 4.3)
}

resource "aws_vpc_security_group_egress_rule" "alb_all" {
  # TODO: Allow outbound traffic from ALB SG (see Section 4.3)
}

resource "aws_security_group" "ecs" {
  # TODO: Create ECS security group "${var.prefix}-ecs-sg" in var.vpc_id (see Section 4.3)
}

resource "aws_vpc_security_group_ingress_rule" "ecs_from_alb" {
  for_each = toset([for p in var.app_ports : tostring(p)])

  # TODO: Allow var.app_ports from aws_security_group.alb.id only (see Section 4.3)
}

resource "aws_vpc_security_group_egress_rule" "ecs_all" {
  # TODO: Allow outbound traffic from ECS SG (see Section 4.3)
}

resource "aws_security_group" "rds" {
  # TODO: Create RDS security group "${var.prefix}-rds-sg" in var.vpc_id (see Section 4.3)
}

resource "aws_vpc_security_group_ingress_rule" "rds_from_ecs" {
  # TODO: Allow PostgreSQL TCP port 5432 from aws_security_group.ecs.id only (see Section 4.3)
}

resource "aws_security_group" "redis" {
  # TODO: Create Redis security group "${var.prefix}-redis-sg" in var.vpc_id (see Section 4.3)
}

resource "aws_vpc_security_group_ingress_rule" "redis_from_ecs" {
  # TODO: Allow Redis TCP port 6379 from aws_security_group.ecs.id only (see Section 4.3)
}

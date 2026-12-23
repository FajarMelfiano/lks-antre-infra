locals {
  # TODO: Define SSM secret mappings and plain environment variables per service (see Section 3.5 & 4.12)
}

resource "aws_ecs_cluster" "this" {
  # TODO: Configure ECS cluster "${var.prefix}-cluster" with containerInsights enabled (see Section 4.12)
}

resource "aws_ecs_cluster_capacity_providers" "this" {
  # TODO: Attach FARGATE capacity provider and default strategy (see Section 4.12)
}

resource "aws_cloudwatch_log_group" "this" {
  for_each = var.services

  # TODO: Create CloudWatch Log Group "/ecs/${var.prefix}-${each.key}" with 14-day retention (see Section 4.12)
}

resource "aws_ecs_task_definition" "this" {
  for_each = var.services

  # TODO: Configure Fargate X86_64 task definition using var.lab_role_arn,
  #       container_definitions (portMappings, environment, secrets, awslogs) (see Section 4.12)
}

resource "aws_ecs_service" "this" {
  for_each = var.services

  # TODO: Configure ECS Fargate service in private_subnet_ids with ecs_sg_id,
  #       load_balancer target_group_arns, deployment_circuit_breaker, and lifecycle ignore_changes (see Section 4.12)
}

resource "aws_appautoscaling_target" "queue_api" {
  # TODO: Register the queue-api service as a scalable target (min 2, max 6 tasks) (see Section 4.12)
}

resource "aws_appautoscaling_policy" "queue_api_cpu" {
  # TODO: Add target tracking policy "${var.prefix}-queue-api-cpu-target" for 60% CPU
  #       (scale-out cooldown 60s, scale-in cooldown 120s) (see Section 4.12)
}

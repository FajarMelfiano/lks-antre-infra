locals {
  # TODO: Define SSM secret mappings and plain environment variables per service (see Section 3.5 & 4.12)
}

resource "aws_ecs_cluster" "this" {
  # TODO: Configure ECS cluster "${var.prefix}-cluster" with containerInsights enabled (see Section 4.12)

  tags = { Name = "${var.prefix}-cluster" }
}

resource "aws_ecs_cluster_capacity_providers" "this" {
  # TODO: Attach FARGATE capacity provider and default_capacity_provider_strategy (see Section 4.12)
}

resource "aws_cloudwatch_log_group" "this" {
  for_each = var.services

  # TODO: Create CloudWatch Log Group "/ecs/${var.prefix}-${each.key}" with 14-day retention (see Section 4.12)

  tags = { Name = "/ecs/${var.prefix}-${each.key}" }
}

resource "aws_ecs_task_definition" "this" {
  for_each = var.services

  # TODO: Configure Fargate X86_64 task definition (family, cpu, memory, execution_role_arn,
  #       task_role_arn, runtime_platform, container_definitions) (see Section 4.12)

  tags = { Name = "${var.prefix}-${each.key}-td" }
}

resource "aws_ecs_service" "this" {
  for_each = var.services

  # TODO: Configure ECS Fargate service (name, cluster, task_definition, desired_count, launch_type,
  #       network_configuration, load_balancer, deployment_circuit_breaker, lifecycle) (see Section 4.12)

  tags = { Name = "${var.prefix}-${each.key}-svc" }
}

resource "aws_appautoscaling_target" "queue_api" {
  # TODO: Register queue-api service as a scalable target (min_capacity = 2, max_capacity = 6) (see Section 4.12)
}

resource "aws_appautoscaling_policy" "queue_api_cpu" {
  # TODO: Add target tracking policy "${var.prefix}-queue-api-cpu-target" for 60% CPU
  #       (scale_out_cooldown = 60, scale_in_cooldown = 120) (see Section 4.12)
}

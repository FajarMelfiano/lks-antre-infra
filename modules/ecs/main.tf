locals {
  # Environment variables injected from SSM Parameter Store (name = parameter key)
  secrets = {
    "queue-api" = {
      DATABASE_URL = "database-url"
      REDIS_URL    = "redis-url"
      SQS_URL      = "sqs-url"
      AWS_REGION   = "aws-region"
      PORT         = "port-api"
      CLINIC_NAME  = "clinic-name"
    }
    "notifier" = {
      SQS_URL        = "sqs-url"
      DYNAMODB_TABLE = "dynamodb-table"
      AWS_REGION     = "aws-region"
      PORT           = "port-notifier"
    }
    "frontend" = {}
  }

  # Plain (non-secret) environment variables
  environment = {
    "queue-api" = { NODE_ENV = "production" }
    "notifier"  = { APP_ENV = "production", RETENTION_DAYS = "30" }
    "frontend"  = {}
  }
}

resource "aws_ecs_cluster" "this" {
  name = "${var.prefix}-cluster"

  setting {
    name  = "containerInsights"
    value = "enabled"
  }

  tags = { Name = "${var.prefix}-cluster" }
}

resource "aws_ecs_cluster_capacity_providers" "this" {
  cluster_name       = aws_ecs_cluster.this.name
  capacity_providers = ["FARGATE"]

  default_capacity_provider_strategy {
    capacity_provider = "FARGATE"
    weight            = 1
  }
}

resource "aws_cloudwatch_log_group" "this" {
  for_each          = var.services
  name              = "/ecs/${var.prefix}-${each.key}"
  retention_in_days = 14
  tags              = { Name = "/ecs/${var.prefix}-${each.key}" }
}

resource "aws_ecs_task_definition" "this" {
  for_each                 = var.services
  family                   = "${var.prefix}-${each.key}-td"
  requires_compatibilities = ["FARGATE"]
  network_mode             = "awsvpc"
  cpu                      = each.value.cpu
  memory                   = each.value.memory
  execution_role_arn       = var.lab_role_arn
  task_role_arn            = var.lab_role_arn

  runtime_platform {
    operating_system_family = "LINUX"
    cpu_architecture        = "X86_64"
  }

  container_definitions = jsonencode([{
    name      = each.value.container_name
    image     = "${var.repository_urls[each.key]}:latest"
    essential = true
    portMappings = [{
      containerPort = each.value.port
      protocol      = "tcp"
    }]
    environment = [for k, v in local.environment[each.key] : { name = k, value = v }]
    secrets     = [for k, p in local.secrets[each.key] : { name = k, value = var.ssm_parameter_arns[p] }]
    logConfiguration = {
      logDriver = "awslogs"
      options = {
        awslogs-group         = aws_cloudwatch_log_group.this[each.key].name # TODO: verify log group name
        awslogs-region        = var.aws_region
        awslogs-stream-prefix = each.key
      }
    }
  }])

  tags = { Name = "${var.prefix}-${each.key}-td" }
}

resource "aws_ecs_service" "this" {
  for_each                          = var.services
  name                              = "${var.prefix}-${each.key}-svc"
  cluster                           = aws_ecs_cluster.this.id
  task_definition                   = aws_ecs_task_definition.this[each.key].arn
  desired_count                     = 2
  launch_type                       = "FARGATE"
  health_check_grace_period_seconds = 60
  propagate_tags                    = "SERVICE"

  network_configuration {
    subnets          = var.private_subnet_ids
    security_groups  = [var.ecs_sg_id]
    assign_public_ip = false
  }

  load_balancer {
    target_group_arn = var.target_group_arns[each.key]
    container_name   = each.value.container_name
    container_port   = each.value.port
  }

  deployment_circuit_breaker {
    enable   = true
    rollback = true
  }

  # The CI/CD pipeline registers new task definition revisions
  lifecycle {
    ignore_changes = [task_definition, desired_count]
  }

  tags = { Name = "${var.prefix}-${each.key}-svc" }
}

# ---------- Auto scaling for the queue-api service
# TODO: Register the queue-api service as a scalable target (min 2, max 6 tasks)
# TODO: Add a target tracking policy named "${var.prefix}-queue-api-cpu-target" that keeps
#       the average CPU utilization of the service at 60%
#       (scale-out cooldown 60 seconds, scale-in cooldown 120 seconds)

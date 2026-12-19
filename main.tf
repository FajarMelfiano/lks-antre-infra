# Root module. DO NOT MODIFY THIS FILE — fix and complete the code inside modules/.

data "aws_caller_identity" "current" {}

data "aws_iam_role" "lab_role" {
  name = var.lab_role_name
}

module "network" {
  source               = "./modules/network"
  prefix               = var.prefix
  vpc_cidr             = var.vpc_cidr
  azs                  = var.azs
  public_subnet_cidrs  = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs
  data_subnet_cidrs    = var.data_subnet_cidrs
}

module "security" {
  source    = "./modules/security"
  prefix    = var.prefix
  vpc_id    = module.network.vpc_id
  app_ports = [for s in var.services : s.port]
}

module "database" {
  source          = "./modules/database"
  prefix          = var.prefix
  data_subnet_ids = module.network.data_subnet_ids
  rds_sg_id       = module.security.rds_sg_id
  db_name         = var.db_name
  db_username     = var.db_username
  db_password     = var.db_password
}

module "cache" {
  source          = "./modules/cache"
  prefix          = var.prefix
  data_subnet_ids = module.network.data_subnet_ids
  redis_sg_id     = module.security.redis_sg_id
}

module "messaging" {
  source = "./modules/messaging"
  prefix = var.prefix
}

module "dynamodb" {
  source = "./modules/dynamodb"
  prefix = var.prefix
}

module "storage" {
  source           = "./modules/storage"
  prefix           = var.prefix
  participant_name = var.participant_name
}

module "ecr" {
  source       = "./modules/ecr"
  prefix       = var.prefix
  repositories = keys(var.services)
}

module "alb" {
  source            = "./modules/alb"
  prefix            = var.prefix
  vpc_id            = module.network.vpc_id
  public_subnet_ids = module.network.public_subnet_ids
  alb_sg_id         = module.security.alb_sg_id
  services          = var.services
  log_bucket        = module.storage.assets_bucket_name
}

module "ssm" {
  source = "./modules/ssm"
  prefix = var.prefix
  parameters = {
    "database-url"   = { type = "SecureString", value = "postgres://${var.db_username}:${var.db_password}@${module.database.endpoint}:5432/${var.db_name}" }
    "redis-url"      = { type = "String", value = "redis://${module.cache.primary_endpoint}:6379" }
    "sqs-url"        = { type = "String", value = module.messaging.queue_url }
    "dynamodb-table" = { type = "String", value = module.dynamodb.table_name }
    "aws-region"     = { type = "String", value = var.aws_region }
    "base-url"       = { type = "String", value = "http://${module.alb.dns_name}" }
    "port-api"       = { type = "String", value = tostring(var.services["queue-api"].port) }
    "port-notifier"  = { type = "String", value = tostring(var.services["notifier"].port) }
    "clinic-name"    = { type = "String", value = var.clinic_name }
  }
}

module "ecs" {
  source             = "./modules/ecs"
  prefix             = var.prefix
  aws_region         = var.aws_region
  lab_role_arn       = data.aws_iam_role.lab_role.arn
  private_subnet_ids = module.network.private_subnet_ids
  ecs_sg_id          = module.security.ecs_sg_id
  services           = var.services
  repository_urls    = module.ecr.repository_urls
  target_group_arns  = module.alb.target_group_arns
  ssm_parameter_arns = module.ssm.parameter_arns
  listener_arn       = module.alb.listener_arn
}

module "monitoring" {
  source         = "./modules/monitoring"
  prefix         = var.prefix
  alert_email    = var.alert_email
  dlq_name       = module.messaging.dlq_name
  alb_arn_suffix = module.alb.arn_suffix
  cluster_name   = module.ecs.cluster_name
  api_service    = module.ecs.service_names["queue-api"]
}

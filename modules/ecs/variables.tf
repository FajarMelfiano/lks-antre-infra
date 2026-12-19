variable "prefix" { type = string }
variable "aws_region" { type = string }
variable "lab_role_arn" { type = string }
variable "private_subnet_ids" { type = list(string) }
variable "ecs_sg_id" { type = string }
variable "repository_urls" { type = map(string) }
variable "target_group_arns" { type = map(string) }
variable "ssm_parameter_arns" { type = map(string) }
variable "listener_arn" { type = string }
variable "services" {
  type = map(object({
    container_name    = string
    port              = number
    cpu               = number
    memory            = number
    health_check_path = string
  }))
}

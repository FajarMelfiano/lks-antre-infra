variable "prefix" { type = string }
variable "vpc_id" { type = string }
variable "public_subnet_ids" { type = list(string) }
variable "alb_sg_id" { type = string }
variable "log_bucket" { type = string }
variable "services" {
  type = map(object({
    container_name    = string
    port              = number
    cpu               = number
    memory            = number
    health_check_path = string
  }))
}

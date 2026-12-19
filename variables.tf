variable "aws_region" {
  description = "Region for every resource"
  type        = string
  default     = "us-east-1"
}

variable "prefix" {
  description = "Naming prefix for every resource"
  type        = string
  default     = "lks-antre"
}

variable "participant_name" {
  description = "Participant name, used in the Owner tag and bucket names (lowercase, no spaces)"
  type        = string
  default     = "surabaya-fajar"
}

variable "lab_role_name" {
  description = "IAM role provided by AWS Academy Learner Lab"
  type        = string
  default     = "LabRole"
}

variable "vpc_cidr" {
  type    = string
  default = "10.50.0.0/16"
}

variable "azs" {
  type    = list(string)
  default = ["us-east-1a", "us-east-1b"]
}

variable "public_subnet_cidrs" {
  type    = list(string)
  default = ["10.50.1.0/24", "10.50.2.0/24"]
}

variable "private_subnet_cidrs" {
  type    = list(string)
  default = ["10.50.11.0/24", "10.50.12.0/24"]
}

variable "data_subnet_cidrs" {
  type    = list(string)
  default = ["10.50.21.0/24", "10.50.22.0/24"]
}

variable "db_name" {
  type    = string
  default = "antre"
}

variable "db_username" {
  type    = string
  default = "antreadmin"
}

variable "db_password" {
  description = "Master password of the RDS instance. Passed from the DB_PASSWORD GitHub secret (TF_VAR_db_password)."
  type        = string
  sensitive   = true
}

variable "clinic_name" {
  type    = string
  default = "Klinik Sehati Jatim"
}

variable "alert_email" {
  description = "E-mail address subscribed to the alert topic"
  type        = string
  default     = "lks-antre-alerts@example.com"
}

variable "services" {
  description = "ECS services of the Antre application"
  type = map(object({
    container_name    = string
    port              = number
    cpu               = number
    memory            = number
    health_check_path = string
  }))
  default = {
    "queue-api" = { container_name = "queue-api", port = 3000, cpu = 512, memory = 1024, health_check_path = "/api/health" }
    "notifier"  = { container_name = "notifier", port = 3001, cpu = 256, memory = 512, health_check_path = "/api/notify/health" }
    "frontend"  = { container_name = "frontend", port = 80, cpu = 256, memory = 512, health_check_path = "/" }
  }
}

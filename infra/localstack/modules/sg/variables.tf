variable "project_name" {
  description = "Short name used as a prefix for all resources"
  type        = string
}

variable "vpc_id" {
  description = "VPC ID where the security groups will be created"
  type        = string
}

variable "backend_container_port" {
  description   = "Port for the backend container"
  type          = number
  default       = 4000
}

variable "rds_port" {
  description   = "Port for the RDS instance"
  type          = number
  default       = 5432
}

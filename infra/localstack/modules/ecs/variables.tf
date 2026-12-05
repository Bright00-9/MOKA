variable "aws_region" {
  description = "AWS region (LocalStack accepts any valid region name)"
  type        = string
  default     = "us-east-1"
}


variable "project_name" {
  description = "Short name used as a prefix for all resources"
  type        = string
  default     = "moka"
}

variable "backend_image" {
  description = "Full image URI (ECR repo URL + tag) for the backend container"
  type        = string
  default     = "moka-backend:latest" # overridden after the ECR repo is created — see README
}

variable "backend_container_port" {
  type    = number
  default = 4000
}

variable "backend_cpu" {
  description = "Fargate task CPU units (256 = .25 vCPU)"
  type        = number
  default     = 256
}

variable "backend_memory" {
  description = "Fargate task memory in MiB"
  type        = number
  default     = 512
}

variable "backend_desired_count" {
  type    = number
  default = 1
}

variable "private_subnet_ids" {
  description = "List of private subnet IDs for the ECS service"
  type        = list(string)
}

variable "alb_target_group_arn" {
  description = "The ARN of the ALB target group"
  type        = string
}

variable "security_group_backend_ids" {
  description = "List of security group IDs for the ECS service"
  type        = list(string)
}

variable "alb_listener_arn" {
  description = "The ARN of the ALB listener"
  type        = string
}

variable "firebase_project_id" {
  type = string
}

variable "firebase_client_email" {
  type = string
}

variable "platform_callback_url" {
  type = string
}

variable "ecs_execution_role_arn" {
  description = "The arn for the ECS task execution role."
  type        = string
}

variable "ecs_task_role_arn" {
  description = "The arn for the ECS task role."
  type        = string
}

variable "database_url_secret_arn" {
  description = "The arn for the database_url secret in Secrets Manager."
  type        = string
}

variable "jwt_secret_arn" {
  description = "The arn for the jwt_secret secret in Secrets Manager."
  type        = string
}

variable "paystack_secret_key_arn" {
  description = "The arn for the paystack_secret_key secret in Secrets Manager."
  type        = string
}

variable "paystack_webhook_secret_arn" {
  description = "The arn for the paystack_webhook_secret secret in Secrets Manager."
  type        = string
}

variable "firebase_private_key_arn" {
  description = "The arn for the firebase_private_key secret in Secrets Manager."
  type        = string
}

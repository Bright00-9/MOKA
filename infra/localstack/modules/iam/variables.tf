variable "project_name" {
  description = "Short name used as a prefix for all resources"
  type        = string
  default     = "moka"
}

variable "database_url_arn" {
  description = "ARN of the database URL secret in AWS Secrets Manager"
  type        = string
}

variable "jwt_secret_arn" {
  description = "ARN of the JWT secret in AWS Secrets Manager"
  type        = string
}

variable "paystack_secret_key_arn" {
  description = "ARN of the Paystack secret key in AWS Secrets Manager"
  type        = string
}

variable "paystack_webhook_secret_arn" {
  description = "ARN of the Paystack webhook secret in AWS Secrets Manager"
  type        = string
}

variable "firebase_private_key_arn" {
  description = "ARN of the Firebase private key secret in AWS Secrets Manager"
  type        = string
}



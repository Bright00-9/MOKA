output database_url_arn {
  description = "The arn for the database_url secret in Secrets Manager."
  value       = aws_secretsmanager_secret.database_url.arn
}

output jwt_secret_arn {
  description = "The arn for the jwt_secret secret in Secrets Manager."
  value       = aws_secretsmanager_secret.jwt_secret.arn
}

output paystack_secret_key_arn {
  description = "The arn for the paystack_secret_key secret in Secrets Manager."
  value       = aws_secretsmanager_secret.paystack_secret_key.arn
}

output paystack_webhook_secret_arn {
  description = "The arn for the paystack_webhook_secret secret in Secrets Manager."
  value       = aws_secretsmanager_secret.paystack_webhook_secret.arn
}

output firebase_private_key_arn {
  description = "The arn for the firebase_private_key secret in Secrets Manager."
  value       = aws_secretsmanager_secret.firebase_private_key.arn
}



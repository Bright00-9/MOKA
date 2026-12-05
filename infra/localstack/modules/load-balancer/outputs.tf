output "alb_dns_name" {
  description = "Point PLATFORM_CALLBACK_URL and the Flutter apps' API_BASE_URL at this"
  value       = aws_lb.backend.dns_name
}

output "alb_target_group_arn" {
  description = "The ARN of the ALB target group"
  value       = aws_lb_target_group.backend.arn
}

output "alb_listener_arn" {
  description = "The ARN of the ALB listener"
  value       = aws_lb_listener.http.arn
}


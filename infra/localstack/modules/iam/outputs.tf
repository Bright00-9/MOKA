output ecs_execution_role_arn {
  description = "The arn for the ECS task execution role."
  value       = aws_iam_role.ecs_execution.arn
}

output ecs_task_role_arn {
  description = "The arn for the ECS task role."
  value       = aws_iam_role.ecs_task.arn
}
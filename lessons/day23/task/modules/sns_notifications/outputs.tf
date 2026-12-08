output "critical_alerts_topic_arn" {
  description = "ARN of the critical alerts SNS topic"
  value       = aws_sns_topic.critical_alert.arn
}

output "performance_alerts_topic_arn" {
  description = "ARN of the performance alerts SNS topic"
  value       = aws_sns_topic.performance_alerts.arn
}

output "log_alerts_topic_arn" {
  description = "ARN of the log alerts SNS topic"
  value       = aws_sns_topic.log_alerts.arn
}

output "critical_alerts_topic_name" {
  description = "Name of the critical alerts SNS topic"
  value       = aws_sns_topic.critical_alert.name
}

output "performance_alerts_topic_name" {
  description = "Name of the performance alerts SNS topic"
  value       = aws_sns_topic.performance_alerts.name
}

output "log_alerts_topic_name" {
  description = "Name of the log alerts SNS topic"
  value       = aws_sns_topic.log_alerts.name
}

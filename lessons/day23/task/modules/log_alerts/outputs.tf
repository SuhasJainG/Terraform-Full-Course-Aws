output "log_alarm_arns" {
  description = "ARNs of all log-based CloudWatch alarms"
  value       = { for key, alarm in aws_cloudwatch_metric_alarm.log_alerts : key => alarm.arn }
}

output "log_alarm_names" {
  description = "Names of all log-based CloudWatch alarms"
  value       = { for key, alarm in aws_cloudwatch_metric_alarm.log_alerts : key => alarm.alarm_name }
}

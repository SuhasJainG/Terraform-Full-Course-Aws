
output "metric_namespace" {
  description = "Custom metrics namespace"
  value       = var.metric_namespace
}

output "error_metric_filter_name" {
  description = "Name of the error metric filter"
  value       = aws_cloudwatch_log_metric_filter.lambda_errors.name
}

output "success_metric_filter_name" {
  description = "Name of the success metric filter"
  value       = aws_cloudwatch_log_metric_filter.successful_processes.name
}

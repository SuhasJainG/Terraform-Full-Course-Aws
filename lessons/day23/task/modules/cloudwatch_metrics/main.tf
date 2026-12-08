resource "aws_cloudwatch_log_metric_filter" "lambda_errors" {
  name           = "${var.function_name}-error-count"
  log_group_name = var.log_group_name
  pattern        = "[timestamp, request_id, level = ERROR*, ...]"

  metric_transformation {
    name          = "LambdaErrors"
    namespace     = var.metric_namespace
    value         = "1"
    default_value = "0"
  }
}

resource "aws_cloudwatch_log_metric_filter" "successful_processes" {
  name           = "${var.function_name}-success-count"
  log_group_name = var.log_group_name
  pattern        = "\"Successfully processed\""

  metric_transformation {
    name          = "SuccessfulProcesses"
    namespace     = var.metric_namespace
    value         = "1"
    default_value = "0"
  }
}

resource "aws_cloudwatch_dashboard" "lambda_monitoring" {
  count          = var.enable_dashboard ? 1 : 0
  dashboard_name = "${var.function_name}-monitoring"

  dashboard_body = jsonencode({
    widgets = [
      {
        type = "metric"
        properties = {
          metrics = [
            ["AWS/Lambda", "Invocations", { stat = "Sum", label = "Invocations" }],
            [".", "Errors", { stat = "Sum", label = "Errors" }],
            [".", "Throttles", { stat = "Sum", label = "Throttles" }]
          ]
          view       = "timeSeries"
          stacked    = false
          region     = var.aws_region
          title      = "Lambda invocations and errors"
          period     = 300
          dimensions = { FunctionName = var.function_name }
        }
        width  = 12
        height = 6
        x      = 0
        y      = 0
      },
      {
        type = "metric"
        properties = {
          metrics = [
            [var.metric_namespace, "LambdaErrors", { stat = "Sum", label = "Log errors" }],
            [".", "SuccessfulProcesses", { stat = "Sum", label = "Successful processes" }]
          ]
          view    = "timeSeries"
          stacked = false
          region  = var.aws_region
          title   = "Application log metrics"
          period  = 300
        }
        width  = 12
        height = 6
        x      = 12
        y      = 0
      }
    ]
  })
}

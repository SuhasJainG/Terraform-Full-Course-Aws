locals {
  log_alerts = {
    timeout = {
      pattern     = "Task timed out"
      metric_name = "TimeoutErrors"
      threshold   = 1
      period      = 60
      severity    = "Critical"
    }
    memory = {
      pattern     = "?\"MemoryError\" ?\"Runtime exited with error: signal: killed\""
      metric_name = "MemoryErrors"
      threshold   = 1
      period      = 60
      severity    = "Critical"
    }
    image_processing = {
      pattern     = "?\"PIL\" ?\"Image processing failed\" ?\"cannot identify image\""
      metric_name = "ImageProcessingErrors"
      threshold   = 2
      period      = 60
      severity    = "Warning"
    }
    s3_permission = {
      pattern     = "?\"AccessDenied\" ?\"Access Denied\" ?\"403\""
      metric_name = "S3PermissionErrors"
      threshold   = 1
      period      = 60
      severity    = "Critical"
    }
    critical = {
      pattern     = "[timestamp, request_id, level = CRITICAL*, ...]"
      metric_name = "CriticalErrors"
      threshold   = 1
      period      = 60
      severity    = "Critical"
    }
    large_image = {
      pattern     = "\"Large image detected\""
      metric_name = "LargeImageWarnings"
      threshold   = 5
      period      = 300
      severity    = "Info"
    }
  }
}

resource "aws_cloudwatch_log_metric_filter" "log_alerts" {
  for_each       = local.log_alerts
  name           = "${var.function_name}-${each.key}"
  log_group_name = var.log_group_name
  pattern        = each.value.pattern

  metric_transformation {
    name          = each.value.metric_name
    namespace     = var.metric_namespace
    value         = "1"
    default_value = "0"
  }
}

resource "aws_cloudwatch_metric_alarm" "log_alerts" {
  for_each            = local.log_alerts
  alarm_name          = "${var.function_name}-${each.key}"
  comparison_operator = "GreaterThanOrEqualToThreshold"
  evaluation_periods  = 1
  metric_name         = each.value.metric_name
  namespace           = var.metric_namespace
  period              = each.value.period
  statistic           = "Sum"
  threshold           = each.value.threshold
  alarm_description   = "Log-based ${each.key} alert for ${var.function_name}"
  alarm_actions       = [var.log_alerts_topic_arn]
  treat_missing_data  = "notBreaching"

  tags = merge(var.tags, {
    Name     = "${var.function_name}-${each.key}"
    Type     = "LogBased"
    Severity = each.value.severity
  })

  depends_on = [aws_cloudwatch_log_metric_filter.log_alerts]
}
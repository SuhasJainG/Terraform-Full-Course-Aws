variable "function_name" {
  description = "Name of the Lambda function"
  type        = string
}

variable "log_group_name" {
  description = "Name of the Lambda CloudWatch log group"
  type        = string
}

variable "metric_namespace" {
  description = "Namespace for custom CloudWatch metrics"
  type        = string
  default     = "ImageProcessor/Lambda"
}

variable "aws_region" {
  description = "AWS region used by the CloudWatch dashboard"
  type        = string
}

variable "enable_dashboard" {
  description = "Whether to create the CloudWatch dashboard"
  type        = bool
  default     = true
}

variable "tags" {
  description = "Common tags"
  type        = map(string)
  default     = {}
}

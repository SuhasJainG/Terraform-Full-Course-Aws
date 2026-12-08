output "upload_bucket_name" {
  description = "Name of the S3 bucket used for image uploads"
  value       = module.s3_buckets.upload_bucket_id
}

output "processed_bucket_name" {
  description = "Name of the S3 bucket used for processed images"
  value       = module.s3_buckets.processed_bucket_id
}

output "lambda_function_name" {
  description = "Name of the image processor Lambda function"
  value       = module.lambda_function.function_name
}

output "region" {
  description = "AWS region containing the deployed resources"
  value       = var.aws_region
}
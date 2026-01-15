# S3 Module Outputs

output "bucket_id" {
  description = "ID of the S3 bucket"
  value       = aws_s3_bucket.main.id
}

output "bucket_arn" {
  description = "ARN of the S3 bucket"
  value       = aws_s3_bucket.main.arn
}

output "bucket_domain_name" {
  description = "Domain name of the S3 bucket"
  value       = aws_s3_bucket.main.bucket_domain_name
}

output "bucket_regional_domain_name" {
  description = "Regional domain name of the S3 bucket"
  value       = aws_s3_bucket.main.bucket_regional_domain_name
}

output "bucket_region" {
  description = "Region of the S3 bucket"
  value       = aws_s3_bucket.main.region
}

output "log_bucket_id" {
  description = "ID of the S3 log bucket"
  value       = var.logging_enabled && var.logging_target_bucket == "" ? aws_s3_bucket.logs[0].id : null
}

output "log_bucket_arn" {
  description = "ARN of the S3 log bucket"
  value       = var.logging_enabled && var.logging_target_bucket == "" ? aws_s3_bucket.logs[0].arn : null
}

output "replication_role_arn" {
  description = "ARN of the IAM role for replication"
  value       = var.replication_configuration != null ? aws_iam_role.replication[0].arn : null
}

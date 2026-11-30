output "bucket_id" {
  description = "S3 bucket ID"
  value       = aws_s3_bucket.test.id
}

output "bucket_arn" {
  description = "S3 bucket ARN"
  value       = aws_s3_bucket.test.arn
}

output "bucket_regional_domain_name" {
  description = "Regional domain name of S3 bucket"
  value       = aws_s3_bucket.test.bucket_regional_domain_name
}
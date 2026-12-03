variable "s3_bucket_regional_domain_name" {
  description = "Regional domain name of the S3 origin"
  type        = string
}

variable "s3_bucket_id" {
  description = "ID of the S3 origin bucket"
  type        = string
}

variable "project_name" {
  description = "Name of the project"
  type        = string
  default     = "raid-homework"
}
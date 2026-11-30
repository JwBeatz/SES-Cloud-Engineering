resource "aws_s3_bucket" "test" {
  bucket_prefix = "raid-homework-test-"

  tags = {
    Name        = "RAID Homework Test"
    Environment = "Development"
    ManagedBy   = "Terraform"
  }
}

resource "aws_s3_bucket_public_access_block" "test" {
  bucket = aws_s3_bucket.test.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}
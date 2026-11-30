output "s3_bucket_name" {
  value = module.s3.bucket_id
}

output "cloudfront_distribution_id" {
  value = module.cloudfront.distribution_id
}

output "cloudfront_domain_name" {
  value = module.cloudfront.domain_name
}

output "website_url" {
  value = module.cloudfront.website_url
}
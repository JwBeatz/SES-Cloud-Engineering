output "instance_profile_name" {
  description = "EC2 IAM instance profile name"
  value       = aws_iam_instance_profile.ec2_ssm.name

  depends_on = [
    aws_iam_role_policy_attachment.ssm_core
  ]
}

output "role_arn" {
  description = "EC2 IAM role ARN"
  value       = aws_iam_role.ec2_ssm.arn
}
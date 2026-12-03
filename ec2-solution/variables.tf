variable "aws_region" {
  description = "AWS deployment region"
  type        = string
  default     = "ap-southeast-2"
}

variable "project_name" {
  description = "Project name"
  type        = string
  default     = "raid-homework"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "github_repo" {
  description = "Public GitHub repository URL"
  type        = string
  default     = "https://github.com/rswiftoffice/SES-Cloud-Homework.git"
}

variable "github_branch" {
  description = "GitHub deployment branch"
  type        = string
  default     = "main"
}

variable "website_path" {
  description = "Website directory within the repository"
  type        = string
  default     = "."
}
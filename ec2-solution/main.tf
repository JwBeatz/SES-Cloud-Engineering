module "vpc" {
  source = "./modules/vpc"

  project_name = var.project_name
  vpc_cidr     = "10.0.0.0/16"
  subnet_cidr  = "10.0.1.0/24"
}

module "iam" {
  source = "./modules/iam"

  project_name = var.project_name
}

module "ec2" {
  source = "./modules/ec2"

  project_name  = var.project_name
  vpc_id        = module.vpc.vpc_id
  subnet_id     = module.vpc.public_subnet_id
  instance_type = var.instance_type

  # Attach SSM instance profile
  iam_instance_profile = module.iam.instance_profile_name

  user_data = templatefile(
    "${path.module}/scripts/user_data.sh.tftpl",
    {
      github_repo   = var.github_repo
      github_branch = var.github_branch
      website_path  = var.website_path
    }
  )

  depends_on = [module.vpc]
}
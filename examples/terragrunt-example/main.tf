# Main Terraform configuration for VPC using Terragrunt
# This file will be used by Terragrunt to call the VPC module

module "vpc" {
  source = "../../"  # Path to the VPC module (relative to this example)

  # Project and Environment
  project_name = var.project_name
  environment  = var.environment
  
  # VPC Configuration
  vpc_cidr = var.vpc_cidr
  
  # Subnet Configurations (using new enhanced interface)
  public_subnets  = var.public_subnets
  private_subnets = var.private_subnets
  
  # Additional Tags
  common_tags = var.common_tags
}

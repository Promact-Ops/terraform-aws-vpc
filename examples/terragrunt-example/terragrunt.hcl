# Terragrunt configuration for AWS VPC Module
# This file demonstrates how to use the VPC module with Terragrunt

# Include the root terragrunt.hcl file (if you have one)
# include "root" {
#   path = find_in_parent_folders()
# }

# Configure Terragrunt to use local state (easier for development and testing)
# Comment out or remove the remote_state block to use local state
# remote_state {
#   backend = "s3"
#   config = {
#     bucket         = "your-terraform-state-bucket"
#     key            = "vpc/${path_relative_to_include()}/terraform.tfstate"
#     region         = "us-east-1"
#     encrypt        = true
#     dynamodb_table = "terraform-locks"
#   }
#   generate = {
#     path      = "backend.tf"
#     if_exists = "overwrite_terragrunt"
#   }
# }

# Configure the AWS Provider
generate "provider" {
  path      = "provider.tf"
  if_exists = "overwrite_terragrunt"
  contents  = <<EOF
terraform {
  required_version = ">= 1.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
    null = {
      source  = "hashicorp/null"
      version = "~> 3.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
  
  default_tags {
    tags = {
      managed_by = "terragrunt"
      module     = "terraform-aws-vpc"
    }
  }
}
EOF
}

# Inputs for the VPC module
inputs = {
  # Project and Environment
  project_name = "webapp"
  environment  = "production"
  
  # VPC Configuration
  vpc_cidr = "10.20.0.0/16"
  
  # Public Subnets Configuration
  public_subnets = [
    {
      cidr_block = "10.20.10.0/24"
      az         = "us-east-1a"
    },
    {
      cidr_block = "10.20.11.0/24"
      az         = "us-east-1b"
    }
  ]
  
  # Private Subnets Configuration
  private_subnets = [
    {
      cidr_block = "10.20.20.0/24"
      az         = "us-east-1a"
    },
    {
      cidr_block = "10.20.21.0/24"
      az         = "us-east-1b"
    }
  ]
  
  # Additional Tags
  common_tags = {
    owner       = "devops-team"
    costcenter  = "IT-001"
    application = "web-application"
    backup      = "true"
  }
}

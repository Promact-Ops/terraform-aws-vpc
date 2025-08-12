# Configure AWS Provider using the aws_region variable from the module
provider "aws" {
  region = "us-east-1"  # This should match the AZs you're using
}

# Advanced example with 3 public + 3 private subnets across multiple AZs
module "vpc" {
  source = "../../"

  project_name = "promact-reusability-poc"
  environment  = "dev"
  vpc_cidr    = "172.16.0.0/16"
  
  # Create 3 public subnets across 3 AZs
  public_subnets = [
    {
      cidr_block = "172.16.10.0/24"
      az         = "us-east-1a"
    },
    {
      cidr_block = "172.16.11.0/24"
      az         = "us-east-1b"
    },
    {
      cidr_block = "172.16.12.0/24"
      az         = "us-east-1c"
    }
  ]
  
  # Create 3 private subnets across 3 AZs
  private_subnets = [
    {
      cidr_block = "172.16.20.0/24"
      az         = "us-east-1a"
    },
    {
      cidr_block = "172.16.21.0/24"
      az         = "us-east-1b"
    },
    {
      cidr_block = "172.16.22.0/24"
      az         = "us-east-1c"
    }
  ]
  
  common_tags = {
    Project     = "web-application"
    Owner       = "devops-team"
    CostCenter  = "IT-001"
  }
}

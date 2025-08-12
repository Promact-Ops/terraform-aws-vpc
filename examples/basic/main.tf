# Configure AWS Provider
provider "aws" {
  region = "us-east-1"  # Default region, can be overridden
}

# Basic example using default values (1 public + 1 private subnet)
module "vpc" {
  source = "../../"

  project_name = "example"
  environment  = "dev"
  
  # Uses default configuration:
  # - 1 public subnet in us-east-1a with CIDR 10.10.10.0/24
  # - 1 private subnet in us-east-1a with CIDR 10.10.11.0/24
}

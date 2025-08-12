variable "project_name" {
  description = "Name of the project (used for resource naming)"
  type        = string
  default     = "main"
}

variable "environment" {
  description = "Environment name (e.g., dev, dev-123, dev01, prodnew02, production, stg, staging, test)"
  type        = string
  default     = "dev"
}

variable "vpc_name" {
  description = "Name of the VPC"
  type        = string
  default     = "main"
}

variable "vpc_cidr" {
  description = "CIDR block for VPC"
  type        = string
  default     = "10.10.0.0/16"
}

variable "public_subnets" {
  description = "List of public subnet configurations with CIDR and AZ"
  type = list(object({
    cidr_block = string
    az         = string
  }))
  default = [
    {
      cidr_block = "10.10.10.0/24"
      az         = "us-east-1a"
    }
  ]
}

variable "private_subnets" {
  description = "List of private subnet configurations with CIDR and AZ"
  type = list(object({
    cidr_block = string
    az         = string
  }))
  default = [
    {
      cidr_block = "10.10.11.0/24"
      az         = "us-east-1a"
    }
  ]
}

variable "enable_dns_hostnames" {
  description = "Enable DNS hostnames in VPC"
  type        = bool
  default     = true
}

variable "enable_dns_support" {
  description = "Enable DNS support in VPC"
  type        = bool
  default     = true
}

variable "map_public_ip_on_launch" {
  description = "Map public IP on launch for public subnets"
  type        = bool
  default     = true
}

variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "common_tags" {
  description = "Common tags to be applied to all resources"
  type        = map(string)
  default = {
    project     = "vpc-module"
    environment = "dev"
    createdby   = "promact-tf-vpc-module"
    costcenter  = "promact-reusable-templates"
  }
}

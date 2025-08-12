# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.0.0] - 2025-08-12

### Added
- Initial release of the AWS VPC Terraform module
- Support for AWS provider version 5.x
- Terraform version 1.0+ compatibility
- Dynamic subnet creation with flexible CIDR and AZ configurations
- Multi-AZ support for high availability
- Automatic Internet Gateway for public subnets
- Separate route tables for public and private subnets
- Comprehensive tagging strategy with project and environment
- Resource naming convention: {project_name}-{environment}-{resource_type}
- Default VPC CIDR: 10.10.0.0/16
- Default public subnet CIDR: 10.10.10.0/24 in us-east-1a
- Default private subnet CIDR: 10.10.11.0/24 in us-east-1a
- Multiple example configurations (basic, advanced, terragrunt, promact)
- Output values for all created resources
- Detailed documentation and README files

### Features
- **Dynamic Subnet Creation**: Create multiple public and private subnets using count meta-argument
- **Flexible Configuration**: Support for any number of subnets across multiple availability zones
- **Automatic Naming**: Consistent resource naming with index and AZ information
- **Security**: Proper route table configuration for public/private subnet isolation
- **Scalability**: Easy to add/remove subnets without code duplication
- **Best Practices**: Follows HashiCorp recommended Terraform patterns

### Technical Details
- Uses Terraform `count` for dynamic resource creation
- Supports `list(object({cidr_block = string, az = string}))` variable types
- Automatic route table associations for all subnets
- Consistent tagging across all resources
- Provider configuration in root modules (best practice)
- Comprehensive output values including subnet details and counts

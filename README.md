# AWS VPC Terraform Module

A comprehensive and flexible Terraform module for creating AWS VPC infrastructure with dynamic subnet creation capabilities.

## 🚀 Features

- **Dynamic Subnet Creation** - Create multiple public and private subnets using flexible variable configurations
- **Multi-AZ Support** - Distribute subnets across multiple Availability Zones
- **Automatic Internet Gateway** - Public subnets automatically get internet access
- **Route Table Management** - Separate route tables for public and private subnets
- **Comprehensive Tagging** - Consistent tagging strategy across all resources
- **Terraform Best Practices** - Follows HashiCorp recommended patterns

## 🚧 Upcoming Features

- **NAT Gateway Support** - Private subnet internet access for outbound traffic (Coming Soon)
- **VPC Endpoints** - Private connectivity to AWS services
- **Network ACLs** - Additional network security controls

## 📋 Requirements

- Terraform >= 1.0
- AWS Provider >= 5.0
- AWS CLI configured with appropriate credentials

## 🔧 Quick Start

### Basic Usage
```hcl
module "vpc" {
  source = "path/to/terraform-aws-vpc"

  project_name = "my-project"
  environment  = "dev"
  
  # Uses defaults: 1 public + 1 private subnet in us-east-1a
}
```

### Multi-Subnet Configuration
```hcl
module "vpc" {
  source = "path/to/terraform-aws-vpc"

  project_name = "production-app"
  environment  = "prod"
  
  vpc_cidr = "172.16.0.0/16"
  
  public_subnets = [
    { cidr_block = "172.16.10.0/24", az = "us-east-1a" },
    { cidr_block = "172.16.11.0/24", az = "us-east-1b" },
    { cidr_block = "172.16.12.0/24", az = "us-east-1c" }
  ]
  
  private_subnets = [
    { cidr_block = "172.16.20.0/24", az = "us-east-1a" },
    { cidr_block = "172.16.21.0/24", az = "us-east-1b" },
    { cidr_block = "172.16.22.0/24", az = "us-east-1c" }
  ]
}
```

## 📚 Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| project_name | Name of the project (used for resource naming) | `string` | `"main"` | yes |
| environment | Environment name (e.g., dev, staging, prod) | `string` | `"dev"` | yes |
| vpc_cidr | CIDR block for the VPC | `string` | `"10.10.0.0/16"` | yes |
| public_subnets | List of public subnet configurations with CIDR and AZ | `list(object({cidr_block = string, az = string}))` | `[{cidr_block = "10.10.10.0/24", az = "us-east-1a"}]` | yes |
| private_subnets | List of private subnet configurations with CIDR and AZ | `list(object({cidr_block = string, az = string}))` | `[{cidr_block = "10.10.11.0/24", az = "us-east-1a"}]` | yes |
| map_public_ip_on_launch | Map public IP on launch for public subnets | `bool` | `true` | no |
| enable_dns_hostnames | Enable DNS hostnames in the VPC | `bool` | `true` | no |
| enable_dns_support | Enable DNS support in the VPC | `bool` | `true` | no |
| common_tags | Common tags to be applied to all resources | `map(string)` | `{}` | no |

## 🏗️ Resources Created

- 1 VPC
- 1 Internet Gateway
- N Public Subnets (based on `public_subnets` variable)
- N Private Subnets (based on `private_subnets` variable)
- 1 Public Route Table (with internet gateway route)
- 1 Private Route Table (no internet access)
- N Route Table Associations

Where N = number of subnets specified in the respective variables.

## 📤 Outputs

| Name | Description |
|------|-------------|
| vpc_id | ID of the VPC |
| vpc_cidr_block | CIDR block of the VPC |
| public_subnet_ids | List of all public subnet IDs |
| private_subnet_ids | List of all private subnet IDs |
| public_subnet_details | Detailed information about all public subnets |
| private_subnet_details | Detailed information about all private subnets |
| internet_gateway_id | ID of the internet gateway |
| route_table_ids | Map of route table IDs (public/private) |
| subnet_count_summary | Summary of subnet counts |

## 🔍 Dynamic Subnet Creation

This module uses Terraform's `count` meta-argument to dynamically create subnets based on input variables.

### Key Benefits
- **No Code Duplication** - Single resource definition handles multiple subnets
- **Flexible Configuration** - Easy to add/remove subnets by modifying variables
- **Consistent Naming** - Automatic naming with index and AZ information
- **Scalable** - Can handle any number of subnets without code changes

### Subnet Variable Structure
```hcl
public_subnets = [
  {
    cidr_block = "10.0.1.0/24"  # Subnet CIDR block
    az         = "us-east-1a"    # Availability Zone
  },
  {
    cidr_block = "10.0.2.0/24"
    az         = "us-east-1b"
  }
]
```

### Automatic Naming
Subnets are automatically named using the pattern:
- **Public**: `{project_name}-{environment}-public-subnet-{az}`
- **Private**: `{project_name}-{environment}-private-subnet-{az}`

Example: `my-project-prod-public-subnet-us-east-1a`

## 📁 Examples

This module includes several examples demonstrating different use cases:

- **[Basic Example](examples/basic/)** - Simple single subnet configuration
- **[Advanced Example](examples/advanced/)** - Multi-subnet, multi-AZ configuration
- **[Terragrunt Example](examples/terragrunt-example/)** - Using Terragrunt for infrastructure management
- **[Promact Example](examples/promact-example/)** - Custom project configuration

## 🚀 Getting Started

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd terraform-aws-vpc
   ```

2. **Choose an example based on your needs:**
   - **[🚀 Basic Example](examples/basic/)** - Start here for simple single subnet configurations
   - **[🏗️ Advanced Example](examples/advanced/)** - Multi-subnet, multi-AZ production setups
   - **[⚡ Terragrunt Example](examples/terragrunt-example/)** - Enterprise-grade infrastructure management
   - **[🎯 Promact Example](examples/promact-example/)** - Custom project-specific configurations

3. **Navigate to your chosen example**
   ```bash
   cd examples/basic  # or advanced, terragrunt-example, promact-example
   ```

4. **Deploy the infrastructure**
   ```bash
   terraform init
   terraform plan
   terraform apply
   ```

## 🔒 Security Features

- **Public Subnets**: Have internet access through Internet Gateway
- **Private Subnets**: No internet access, suitable for database servers and internal services
- **Route Tables**: Properly configured for security isolation
- **Multi-AZ Security**: Resources distributed across availability zones for fault tolerance

## 📈 Scaling

To add more subnets, simply modify the `public_subnets` or `private_subnets` variables:

```hcl
# Add a fourth public subnet
public_subnets = [
  { cidr_block = "10.0.1.0/24", az = "us-east-1a" },
  { cidr_block = "10.0.2.0/24", az = "us-east-1b" },
  { cidr_block = "10.0.3.0/24", az = "us-east-1c" },
  { cidr_block = "10.0.4.0/24", az = "us-east-1d" }  # New subnet
]
```

## 🔮 Roadmap

- **NAT Gateway Support** - Enable private subnets to access internet for outbound traffic
- **VPC Endpoints** - Private connectivity to AWS services without internet gateway
- **Network ACLs** - Additional network-level security controls
- **Flow Logs** - Network traffic monitoring and logging
- **Transit Gateway** - Multi-VPC connectivity support

## 🚀 Best Practices

1. **CIDR Planning**: Plan ranges to accommodate future growth
2. **AZ Distribution**: Distribute subnets across multiple AZs for high availability
3. **Consistent Naming**: Use clear, descriptive project and environment names
4. **Tagging Strategy**: Apply consistent tags for cost tracking and ownership

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Submit a pull request

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

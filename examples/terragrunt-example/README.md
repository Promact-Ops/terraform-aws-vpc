# Terragrunt VPC Example

This example demonstrates how to use the AWS VPC module with **Terragrunt**, a powerful tool that helps you write DRY, maintainable, and scalable Terraform code.

## 🎯 What This Example Creates

- **1 VPC** with CIDR `10.20.0.0/16`
- **2 Public Subnets** across 2 Availability Zones:
  - `10.20.10.0/24` in `us-east-1a`
  - `10.20.11.0/24` in `us-east-1b`
- **2 Private Subnets** across 2 Availability Zones:
  - `10.20.20.0/24` in `us-east-1a`
  - `10.20.21.0/24` in `us-east-1b`
- **1 Internet Gateway** for public subnet internet access
- **2 Route Tables** (public and private)
- **4 Route Table Associations** (2 public + 2 private)

## 🚀 Why Terragrunt?

Terragrunt provides several advantages over plain Terraform:

✅ **DRY Principle** - No repeated configuration across environments
✅ **Environment Management** - Easy switching between dev/staging/prod
✅ **State Management** - Remote state backends with locking
✅ **Dependency Management** - Handle complex infrastructure dependencies
✅ **Provider Generation** - Dynamic provider configuration
✅ **Consistent Workflow** - Same commands across all environments

## 📁 Files

- `terragrunt.hcl` - Terragrunt configuration with inputs and provider generation
- `main.tf` - Main Terraform configuration calling the VPC module
- `outputs.tf` - Output values from the VPC module
- `versions.tf` - Terraform version requirements
- `README.md` - This file

## 🔧 Configuration

### terragrunt.hcl
```hcl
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
  project_name = "webapp"
  environment  = "production"
  
  vpc_cidr = "10.20.0.0/16"
  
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
  
  common_tags = {
    owner       = "devops-team"
    costcenter  = "IT-001"
    application = "web-application"
    backup      = "true"
  }
}
```

### main.tf
```hcl
module "vpc" {
  source = "../../"  # Path to the VPC module
  
  project_name = var.project_name
  environment  = var.environment
  
  vpc_cidr = var.vpc_cidr
  
  public_subnets  = var.public_subnets
  private_subnets = var.private_subnets
  
  common_tags = var.common_tags
}
```

## 🚀 How to Run

### Prerequisites
- **Terraform** >= 1.0 installed
- **Terragrunt** >= 0.58.0 installed
- **AWS CLI** configured with appropriate credentials
- Access to `us-east-1` region

### Install Terragrunt

#### On Linux/macOS:
```bash
# Using Homebrew (macOS)
brew install terragrunt

# Using curl
curl -fsSL https://github.com/gruntwork-io/terragrunt/releases/download/v0.58.6/terragrunt_linux_amd64 -o terragrunt
chmod +x terragrunt
sudo mv terragrunt /usr/local/bin/
```

#### On Windows:
```bash
# Using Chocolatey
choco install terragrunt

# Using Scoop
scoop install terragrunt
```

### Steps

1. **Navigate to the example directory**
   ```bash
   cd examples/terragrunt-example
   ```

2. **Verify Terragrunt installation**
   ```bash
   terragrunt --version
   ```

3. **Initialize Terragrunt**
   ```bash
   terragrunt init
   ```

4. **Review the plan**
   ```bash
   terragrunt plan
   ```

5. **Apply the configuration**
   ```bash
   terragrunt apply
   ```

6. **Verify outputs**
   ```bash
   terragrunt output
   ```

## 📊 Expected Outputs

After successful deployment, you'll see:

```hcl
vpc_id = "vpc-xxxxxxxxx"
vpc_cidr = "10.20.0.0/16"
public_subnet_ids = ["subnet-xxxxxxxxx", "subnet-yyyyyyyyy"]
private_subnet_ids = ["subnet-aaaaaaaaa", "subnet-bbbbbbbbb"]
public_subnet_details = [
  {
    "arn" = "arn:aws:ec2:us-east-1:xxxxxxxxx:subnet/subnet-xxxxxxxxx"
    "az" = "us-east-1a"
    "cidr_block" = "10.20.10.0/24"
    "id" = "subnet-xxxxxxxxx"
    "name" = "webapp-production-public-subnet-us-east-1a"
  },
  {
    "arn" = "arn:aws:ec2:us-east-1:xxxxxxxxx:subnet/subnet-yyyyyyyyy"
    "az" = "us-east-1b"
    "cidr_block" = "10.20.11.0/24"
    "id" = "subnet-yyyyyyyyy"
    "name" = "webapp-production-public-subnet-us-east-1b"
  }
]
private_subnet_details = [
  {
    "arn" = "arn:aws:ec2:us-east-1:xxxxxxxxx:subnet/subnet-aaaaaaaaa"
    "az" = "us-east-1a"
    "cidr_block" = "10.20.20.0/24"
    "id" = "subnet-aaaaaaaaa"
    "name" = "webapp-production-private-subnet-us-east-1a"
  },
  {
    "arn" = "arn:aws:ec2:us-east-1:xxxxxxxxx:subnet/subnet-bbbbbbbbb"
    "az" = "us-east-1b"
    "cidr_block" = "10.20.21.0/24"
    "id" = "subnet-bbbbbbbbb"
    "name" = "webapp-production-private-subnet-us-east-1b"
  }
]
subnet_count_summary = {
  "private_subnets" = 2
  "public_subnets" = 2
  "total_subnets" = 4
}
```

## 🏷️ Resource Naming

Resources will be named using the pattern:
- **VPC**: `webapp-production-vpc`
- **Public Subnets**: 
  - `webapp-production-public-subnet-us-east-1a`
  - `webapp-production-public-subnet-us-east-1b`
- **Private Subnets**:
  - `webapp-production-private-subnet-us-east-1a`
  - `webapp-production-private-subnet-us-east-1b`
- **Internet Gateway**: `webapp-production-igw`
- **Route Tables**: `webapp-production-public-rt`, `webapp-production-private-rt`

## 🔒 Security Features

- **Public Subnets**: Have internet access through Internet Gateway
- **Private Subnets**: No internet access, suitable for database servers and internal services
- **Route Tables**: Properly configured for security isolation
- **Multi-AZ Security**: Resources distributed across availability zones for fault tolerance
- **Enhanced Tags**: Additional tags including `managed_by = "terragrunt"`

## 🌐 Network Architecture

```
Internet Gateway
       |
       v
   ┌─────────┬─────────┐
   │ Public  │ Public  │
   │Subnet 1 │Subnet 2 │
   │10.20.10 │10.20.11 │
   │us-east-1a│us-east-1b│
   └─────────┴─────────┘
       │         │
       v         v
   ┌─────────┬─────────┐
   │Private  │Private  │
   │Subnet 1 │Subnet 2 │
   │10.20.20 │10.20.21 │
   │us-east-1a│us-east-1b│
   └─────────┴─────────┘
```

## 🚀 Advanced Terragrunt Features

### Remote State Management
Uncomment and configure the remote state block in `terragrunt.hcl`:

```hcl
remote_state {
  backend = "s3"
  config = {
    bucket         = "your-terraform-state-bucket"
    key            = "vpc/${path_relative_to_include()}/terraform.tfstate"
    region         = "us-east-1"
    encrypt        = true
    dynamodb_table = "terraform-locks"
  }
  generate = {
    path      = "backend.tf"
    if_exists = "overwrite_terragrunt"
  }
}
```

### Root Configuration
Create a root `terragrunt.hcl` file for common configurations:

```hcl
# root/terragrunt.hcl
remote_state {
  backend = "s3"
  config = {
    bucket         = "your-terraform-state-bucket"
    key            = "${path_relative_to_include()}/terraform.tfstate"
    region         = "us-east-1"
    encrypt        = true
    dynamodb_table = "terraform-locks"
  }
  generate = {
    path      = "backend.tf"
    if_exists = "overwrite_terragrunt"
  }
}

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
  }
}

provider "aws" {
  region = "us-east-1"
}
EOF
}
```

Then include it in your example:

```hcl
# examples/terragrunt-example/terragrunt.hcl
include "root" {
  path = find_in_parent_folders()
}

# Your specific inputs here...
inputs = {
  project_name = "webapp"
  environment  = "production"
  # ... other inputs
}
```

### Environment-Specific Configurations
Create different configurations for different environments:

```bash
examples/
├── terragrunt-example/
│   ├── dev/
│   │   └── terragrunt.hcl  # Development configuration
│   ├── staging/
│   │   └── terragrunt.hcl  # Staging configuration
│   └── prod/
│       └── terragrunt.hcl  # Production configuration
```

## 📈 Scaling Capabilities

### Adding More Subnets
To add more subnets, simply modify the `public_subnets` or `private_subnets` in `terragrunt.hcl`:

```hcl
public_subnets = [
  {
    cidr_block = "10.20.10.0/24"
    az         = "us-east-1a"
  },
  {
    cidr_block = "10.20.11.0/24"
    az         = "us-east-1b"
  },
  {
    cidr_block = "10.20.12.0/24"  # New subnet
    az         = "us-east-1c"      # New AZ
  }
]
```

### Environment-Specific Scaling
Different environments can have different subnet configurations:

```hcl
# dev/terragrunt.hcl
inputs = {
  public_subnets = [
    { cidr_block = "10.20.10.0/24", az = "us-east-1a" }
  ]
  private_subnets = [
    { cidr_block = "10.20.20.0/24", az = "us-east-1a" }
  ]
}

# prod/terragrunt.hcl
inputs = {
  public_subnets = [
    { cidr_block = "10.20.10.0/24", az = "us-east-1a" },
    { cidr_block = "10.20.11.0/24", az = "us-east-1b" },
    { cidr_block = "10.20.12.0/24", az = "us-east-1c" }
  ]
  private_subnets = [
    { cidr_block = "10.20.20.0/24", az = "us-east-1a" },
    { cidr_block = "10.20.21.0/24", az = "us-east-1b" },
    { cidr_block = "10.20.22.0/24", az = "us-east-1c" }
  ]
}
```

## 🧹 Cleanup

To destroy the infrastructure:

```bash
terragrunt destroy
```

## 💡 Use Cases

This Terragrunt configuration is ideal for:
- **Production environments** requiring high availability
- **Multi-environment deployments** (dev, staging, prod)
- **Team collaboration** with consistent infrastructure patterns
- **Enterprise environments** requiring remote state management
- **CI/CD pipelines** with automated infrastructure deployment
- **Multi-project management** with shared configurations

## 🔄 Next Steps

After mastering this Terragrunt example, consider:
- **Creating a root configuration** for common settings
- **Setting up remote state** with S3 backend
- **Implementing environment-specific configurations**
- **Adding dependency management** between different infrastructure components
- **Integrating with CI/CD pipelines** for automated deployments

## 📚 Related Documentation

- [Main Module README](../../README.md)
- [Basic Example](../basic/) - Simple single subnet configuration
- [Advanced Example](../advanced/) - Multi-subnet, multi-AZ configuration
- [Terragrunt Documentation](https://terragrunt.gruntwork.io/)
- [Terraform Documentation](https://www.terraform.io/docs)
- [AWS VPC Documentation](https://docs.aws.amazon.com/vpc/)
- [Terragrunt Best Practices](https://terragrunt.gruntwork.io/docs/best-practices/)

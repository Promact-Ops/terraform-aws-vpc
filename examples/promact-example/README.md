# Promact VPC Example

This example demonstrates a custom project configuration using the AWS VPC module with specific naming conventions and tagging strategies suitable for Promact projects.

## 🎯 What This Example Creates

- **1 VPC** with CIDR `10.30.0.0/16`
- **2 Public Subnets** across 2 Availability Zones:
  - `10.30.10.0/24` in `us-east-1b`
  - `10.30.11.0/24` in `us-east-1c`
- **2 Private Subnets** across 2 Availability Zones:
  - `10.30.20.0/24` in `us-east-1b`
  - `10.30.21.0/24` in `us-east-1c`
- **1 Internet Gateway** for public subnet internet access
- **2 Route Tables** (public and private)
- **4 Route Table Associations** (2 public + 2 private)

## 📁 Files

- `main.tf` - Main Terraform configuration calling the VPC module
- `outputs.tf` - Output values from the VPC module
- `versions.tf` - Terraform and provider version requirements
- `README.md` - This file

## 🔧 Configuration

### main.tf
```hcl
module "vpc" {
  source = "../../"  # Path to the VPC module
  
  project_name = "promact"
  environment  = "dev"
  
  vpc_cidr = "10.30.0.0/16"
  
  # Create 2 public subnets across 2 AZs
  public_subnets = [
    {
      cidr_block = "10.30.10.0/24"
      az         = "us-east-1b"
    },
    {
      cidr_block = "10.30.11.0/24"
      az         = "us-east-1c"
    }
  ]
  
  # Create 2 private subnets across 2 AZs
  private_subnets = [
    {
      cidr_block = "10.30.20.0/24"
      az         = "us-east-1b"
    },
    {
      cidr_block = "10.30.21.0/24"
      az         = "us-east-1c"
    }
  ]
  
  common_tags = {
    Project     = "promact-reusability"
    Owner       = "promact-devops"
    CostCenter  = "PROM-001"
    Environment = "development"
  }
}
```

### Key Features
- **Custom Project Naming**: Uses "promact" as the project identifier
- **Specific AZ Selection**: Chooses `us-east-1b` and `us-east-1c` for subnets
- **Custom CIDR Range**: Uses `10.30.0.0/16` VPC with organized subnet ranges
- **Project-Specific Tags**: Tags tailored for Promact project management
- **Balanced Distribution**: 2 subnets per type across 2 availability zones

## 🚀 How to Run

### Prerequisites
- Terraform >= 1.0 installed
- AWS CLI configured with appropriate credentials
- Access to `us-east-1` region
- Understanding of basic Terraform concepts

### Steps

1. **Navigate to the example directory**
   ```bash
   cd examples/promact-example
   ```

2. **Initialize Terraform**
   ```bash
   terraform init
   ```

3. **Review the plan**
   ```bash
   terraform plan
   ```

4. **Apply the configuration**
   ```bash
   terraform apply
   ```

5. **Verify outputs**
   ```bash
   terraform output
   ```

## 📊 Expected Outputs

After successful deployment, you'll see:

```hcl
vpc_id = "vpc-xxxxxxxxx"
vpc_cidr = "10.30.0.0/16"
public_subnet_ids = ["subnet-xxxxxxxxx", "subnet-yyyyyyyyy"]
private_subnet_ids = ["subnet-aaaaaaaaa", "subnet-bbbbbbbbb"]
public_subnet_details = [
  {
    "arn" = "arn:aws:ec2:us-east-1:xxxxxxxxx:subnet/subnet-xxxxxxxxx"
    "az" = "us-east-1b"
    "cidr_block" = "10.30.10.0/24"
    "id" = "subnet-xxxxxxxxx"
    "name" = "promact-dev-public-subnet-us-east-1b"
  },
  {
    "arn" = "arn:aws:ec2:us-east-1:xxxxxxxxx:subnet/subnet-yyyyyyyyy"
    "az" = "us-east-1c"
    "cidr_block" = "10.30.11.0/24"
    "id" = "subnet-yyyyyyyyy"
    "name" = "promact-dev-public-subnet-us-east-1c"
  }
]
private_subnet_details = [
  {
    "arn" = "arn:aws:ec2:us-east-1:xxxxxxxxx:subnet/subnet-aaaaaaaaa"
    "az" = "us-east-1b"
    "cidr_block" = "10.30.20.0/24"
    "id" = "subnet-aaaaaaaaa"
    "name" = "promact-dev-private-subnet-us-east-1b"
  },
  {
    "arn" = "arn:aws:ec2:us-east-1:xxxxxxxxx:subnet/subnet-bbbbbbbbb"
    "az" = "us-east-1c"
    "cidr_block" = "10.30.21.0/24"
    "id" = "subnet-bbbbbbbbb"
    "name" = "promact-dev-private-subnet-us-east-1c"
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
- **VPC**: `promact-dev-vpc`
- **Public Subnets**: 
  - `promact-dev-public-subnet-us-east-1b`
  - `promact-dev-public-subnet-us-east-1c`
- **Private Subnets**:
  - `promact-dev-private-subnet-us-east-1b`
  - `promact-dev-private-subnet-us-east-1c`
- **Internet Gateway**: `promact-dev-igw`
- **Route Tables**: `promact-dev-public-rt`, `promact-dev-private-rt`

## 🔒 Security Features

- **Public Subnets**: Have internet access through Internet Gateway
- **Private Subnets**: No internet access, suitable for database servers and internal services
- **Route Tables**: Properly configured for security isolation
- **Multi-AZ Security**: Resources distributed across availability zones for fault tolerance
- **Project-Specific Tags**: Custom tagging for Promact project management

## 🌐 Network Architecture

```
Internet Gateway
       |
       v
   ┌─────────┬─────────┐
   │ Public  │ Public  │
   │Subnet 1 │Subnet 2 │
   │10.30.10 │10.30.11 │
   │us-east-1b│us-east-1c│
   └─────────┴─────────┘
       │         │
       v         v
   ┌─────────┬─────────┐
   │Private  │Private  │
   │Subnet 1 │Subnet 2 │
   │10.30.20 │10.30.21 │
   │us-east-1b│us-east-1c│
   └─────────┴─────────┘
```

## 📈 Scaling Capabilities

### Adding More Subnets
To add more subnets, simply modify the `public_subnets` or `private_subnets` variables:

```hcl
public_subnets = [
  {
    cidr_block = "10.30.10.0/24"
    az         = "us-east-1b"
  },
  {
    cidr_block = "10.30.11.0/24"
    az         = "us-east-1c"
  },
  {
    cidr_block = "10.30.12.0/24"  # New subnet
    az         = "us-east-1a"      # New AZ
  }
]
```

### Using Different AZs
To use different availability zones:

```hcl
public_subnets = [
  {
    cidr_block = "10.30.10.0/24"
    az         = "us-east-1a"  # Changed AZ
  },
  {
    cidr_block = "10.30.11.0/24"
    az         = "us-east-1b"  # Changed AZ
  }
]
```

## 🧹 Cleanup

To destroy the infrastructure:

```bash
terraform destroy
```

## 💡 Use Cases

This Promact configuration is ideal for:
- **Promact project deployments** with specific naming conventions
- **Development environments** requiring custom CIDR ranges
- **Project-specific infrastructure** with dedicated resources
- **Team collaboration** on Promact projects
- **Custom tagging strategies** for project management
- **Specific AZ requirements** for compliance or performance

## 🔄 Next Steps

After mastering this Promact example, consider:
- **[Basic Example](../basic/)** - Simple single subnet configuration
- **[Advanced Example](../advanced/)** - Multi-subnet, multi-AZ configuration
- **[Terragrunt Example](../terragrunt-example/)** - Advanced infrastructure management
- **Customizing CIDR ranges** for your specific network requirements
- **Adding more availability zones** for high availability
- **Implementing project-specific security policies**

## 📚 Related Documentation

- [Main Module README](../../README.md)
- [Basic Example](../basic/) - Simple single subnet configuration
- [Advanced Example](../advanced/) - Multi-subnet, multi-AZ configuration
- [Terraform Documentation](https://www.terraform.io/docs)
- [AWS VPC Documentation](https://docs.aws.amazon.com/vpc/)
- [Promact Project Guidelines](https://promact.com/) (if applicable)

## 🏢 Promact Project Specifics

### Project Naming Convention
- **Project**: `promact` - Identifies this as a Promact project
- **Environment**: `dev` - Development environment
- **Resource Prefix**: All resources are prefixed with `promact-dev-`

### Cost Center
- **Cost Center**: `PROM-001` - Specific cost tracking for Promact projects
- **Owner**: `promact-devops` - DevOps team ownership
- **Project**: `promact-reusability` - Specific project identifier

### Network Design
- **VPC CIDR**: `10.30.0.0/16` - Dedicated CIDR range for Promact projects
- **Subnet Ranges**: 
  - Public: `10.30.10.0/24` to `10.30.19.0/24`
  - Private: `10.30.20.0/24` to `10.30.29.0/24`
- **AZ Selection**: `us-east-1b` and `us-east-1c` for balanced distribution

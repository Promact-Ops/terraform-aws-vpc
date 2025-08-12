# Advanced VPC Example

This example demonstrates the advanced usage of the AWS VPC module with multiple public and private subnets distributed across multiple Availability Zones for high availability and scalability.

## 🎯 What This Example Creates

- **1 VPC** with CIDR `172.16.0.0/16`
- **3 Public Subnets** across 3 Availability Zones:
  - `172.16.10.0/24` in `us-east-1a`
  - `172.16.11.0/24` in `us-east-1b`
  - `172.16.12.0/24` in `us-east-1c`
- **3 Private Subnets** across 3 Availability Zones:
  - `172.16.20.0/24` in `us-east-1a`
  - `172.16.21.0/24` in `us-east-1b`
  - `172.16.22.0/24` in `us-east-1c`
- **1 Internet Gateway** for public subnet internet access
- **2 Route Tables** (public and private)
- **6 Route Table Associations** (3 public + 3 private)

## 📁 Files

- `main.tf` - Main Terraform configuration calling the VPC module
- `outputs.tf` - Output values from the VPC module
- `versions.tf` - Terraform and provider version requirements
- `README.md` - This file

## 🔧 Configuration

### main.tf
```hcl
provider "aws" {
  region = "us-east-1"
}

module "vpc" {
  source = "../../"  # Path to the VPC module
  
  project_name = "promact-reusability-poc"
  environment  = "dev"
  
  vpc_cidr = "172.16.0.0/16"
  
  # Create 3 public subnets across multiple AZs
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
  
  # Create 3 private subnets across multiple AZs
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
```

### Key Features
- **Multi-AZ Distribution**: Subnets spread across 3 availability zones
- **Scalable Architecture**: Easy to add/remove subnets by modifying the lists
- **Custom CIDR Ranges**: Uses `172.16.0.0/16` VPC with organized subnet ranges
- **Enhanced Tagging**: Additional business tags for cost tracking and ownership
- **High Availability**: Resources distributed across multiple AZs for fault tolerance

## 🚀 How to Run

### Prerequisites
- Terraform >= 1.0 installed
- AWS CLI configured with appropriate credentials
- Access to `us-east-1` region
- Understanding of basic Terraform concepts

### Steps

1. **Navigate to the example directory**
   ```bash
   cd examples/advanced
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
vpc_cidr = "172.16.0.0/16"
public_subnet_ids = ["subnet-xxxxxxxxx", "subnet-yyyyyyyyy", "subnet-zzzzzzzzz"]
private_subnet_ids = ["subnet-aaaaaaaaa", "subnet-bbbbbbbbb", "subnet-ccccccccc"]
public_subnet_details = [
  {
    "arn" = "arn:aws:ec2:us-east-1:xxxxxxxxx:subnet/subnet-xxxxxxxxx"
    "az" = "us-east-1a"
    "cidr_block" = "172.16.10.0/24"
    "id" = "subnet-xxxxxxxxx"
    "name" = "promact-reusability-poc-dev-public-subnet-us-east-1a"
  },
  {
    "arn" = "arn:aws:ec2:us-east-1:xxxxxxxxx:subnet/subnet-yyyyyyyyy"
    "az" = "us-east-1b"
    "cidr_block" = "172.16.11.0/24"
    "id" = "subnet-yyyyyyyyy"
    "name" = "promact-reusability-poc-dev-public-subnet-us-east-1b"
  },
  {
    "arn" = "arn:aws:ec2:us-east-1:xxxxxxxxx:subnet/subnet-zzzzzzzzz"
    "az" = "us-east-1c"
    "cidr_block" = "172.16.12.0/24"
    "id" = "subnet-zzzzzzzzz"
    "name" = "promact-reusability-poc-dev-public-subnet-us-east-1c"
  }
]
private_subnet_details = [
  {
    "arn" = "arn:aws:ec2:us-east-1:xxxxxxxxx:subnet/subnet-aaaaaaaaa"
    "az" = "us-east-1a"
    "cidr_block" = "172.16.20.0/24"
    "id" = "subnet-aaaaaaaaa"
    "name" = "promact-reusability-poc-dev-private-subnet-us-east-1a"
  },
  {
    "arn" = "arn:aws:ec2:us-east-1:xxxxxxxxx:subnet/subnet-bbbbbbbbb"
    "az" = "us-east-1b"
    "cidr_block" = "172.16.21.0/24"
    "id" = "subnet-bbbbbbbbb"
    "name" = "promact-reusability-poc-dev-private-subnet-us-east-1b"
  },
  {
    "arn" = "arn:aws:ec2:us-east-1:xxxxxxxxx:subnet/subnet-ccccccccc"
    "az" = "us-east-1c"
    "cidr_block" = "172.16.22.0/24"
    "id" = "subnet-ccccccccc"
    "name" = "promact-reusability-poc-dev-private-subnet-us-east-1c"
  }
]
subnet_count_summary = {
  "private_subnets" = 3
  "public_subnets" = 3
  "total_subnets" = 6
}
```

## 🏷️ Resource Naming

Resources will be named using the pattern:
- **VPC**: `promact-reusability-poc-dev-vpc`
- **Public Subnets**: 
  - `promact-reusability-poc-dev-public-subnet-us-east-1a`
  - `promact-reusability-poc-dev-public-subnet-us-east-1b`
  - `promact-reusability-poc-dev-public-subnet-us-east-1c`
- **Private Subnets**:
  - `promact-reusability-poc-dev-private-subnet-us-east-1a`
  - `promact-reusability-poc-dev-private-subnet-us-east-1b`
  - `promact-reusability-poc-dev-private-subnet-us-east-1c`
- **Internet Gateway**: `promact-reusability-poc-dev-igw`
- **Route Tables**: `promact-reusability-poc-dev-public-rt`, `promact-reusability-poc-dev-private-rt`

## 🔒 Security Features

- **Public Subnets**: Have internet access through Internet Gateway
- **Private Subnets**: No internet access, suitable for database servers and internal services
- **Route Tables**: Properly configured for security isolation
- **Multi-AZ Security**: Resources distributed across availability zones for fault tolerance
- **Tags**: Enhanced tagging with project, owner, and cost center information

## 🌐 Network Architecture

```
Internet Gateway
       |
       v
   ┌─────────┬─────────┬─────────┐
   │ Public  │ Public  │ Public  │
   │Subnet 1 │Subnet 2 │Subnet 3 │
   │172.16.10│172.16.11│172.16.12│
   │us-east-1a│us-east-1b│us-east-1c│
   └─────────┴─────────┴─────────┘
       │         │         │
       v         v         v
   ┌─────────┬─────────┬─────────┐
   │Private  │Private  │Private  │
   │Subnet 1 │Subnet 2 │Subnet 3 │
   │172.16.20│172.16.21│172.16.22│
   │us-east-1a│us-east-1b│us-east-1c│
   └─────────┴─────────┴─────────┘
```

## 📈 Scaling Capabilities

### Adding More Subnets
To add a fourth public subnet, simply modify the `public_subnets` variable:

```hcl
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
  },
  {
    cidr_block = "172.16.13.0/24"  # New subnet
    az         = "us-east-1d"       # New AZ
  }
]
```

### Adding More AZs
To use a fourth availability zone:

```hcl
public_subnets = [
  # ... existing subnets ...
  {
    cidr_block = "172.16.13.0/24"
    az         = "us-east-1d"  # New AZ
  }
]
```

## 🧹 Cleanup

To destroy the infrastructure:

```bash
terraform destroy
```

## 💡 Use Cases

This advanced configuration is ideal for:
- **Production environments** requiring high availability
- **Multi-tier applications** with separate public and private components
- **Load balancer deployments** across multiple AZs
- **Database clusters** with read replicas in different AZs
- **Microservices architectures** requiring network isolation
- **Disaster recovery** scenarios with multi-AZ redundancy

## 🔄 Next Steps

After mastering this advanced example, consider:
- **[Terragrunt Example](../terragrunt-example/)** - Advanced infrastructure management with Terragrunt
- **Customizing CIDR ranges** for your specific network requirements
- **Adding NAT Gateways** for private subnet internet access
- **Implementing VPC Endpoints** for AWS service access
- **Adding Network ACLs** for additional security layers

## 📚 Related Documentation

- [Main Module README](../../README.md)
- [Basic Example](../basic/) - Simple single subnet configuration
- [Terraform Documentation](https://www.terraform.io/docs)
- [AWS VPC Documentation](https://docs.aws.amazon.com/vpc/)
- [AWS Multi-AZ Best Practices](https://docs.aws.amazon.com/wellarchitected/latest/reliability-pillar/design-multi-az-deployments.html)

# Basic VPC Example

This example demonstrates the simplest usage of the AWS VPC module with a single public and private subnet configuration.

## 🎯 What This Example Creates

- **1 VPC** with CIDR `10.10.0.0/16`
- **1 Public Subnet** with CIDR `10.10.10.0/24` in `us-east-1a`
- **1 Private Subnet** with CIDR `10.10.11.0/24` in `us-east-1a`
- **1 Internet Gateway** for public subnet internet access
- **2 Route Tables** (public and private)
- **2 Route Table Associations**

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
  
  project_name = "example"
  environment  = "dev"
  
  # Uses default values for:
  # - vpc_cidr: "10.10.0.0/16"
  # - public_subnets: [{cidr_block = "10.10.10.0/24", az = "us-east-1a"}]
  # - private_subnets: [{cidr_block = "10.10.11.0/24", az = "us-east-1a"}]
}
```

### Key Points
- **Minimal Configuration**: Only requires `project_name` and `environment`
- **Default Values**: Uses sensible defaults for VPC and subnet CIDRs
- **Single AZ**: Both subnets are in the same availability zone
- **Provider Configuration**: AWS provider configured for `us-east-1` region

## 🚀 How to Run

### Prerequisites
- Terraform >= 1.0 installed
- AWS CLI configured with appropriate credentials
- Access to `us-east-1` region

### Steps

1. **Navigate to the example directory**
   ```bash
   cd examples/basic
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
vpc_cidr = "10.10.0.0/16"
public_subnet_ids = ["subnet-xxxxxxxxx"]
private_subnet_ids = ["subnet-xxxxxxxxx"]
public_subnet_details = [
  {
    "arn" = "arn:aws:ec2:us-east-1:xxxxxxxxx:subnet/subnet-xxxxxxxxx"
    "az" = "us-east-1a"
    "cidr_block" = "10.10.10.0/24"
    "id" = "subnet-xxxxxxxxx"
    "name" = "example-dev-public-subnet-us-east-1a"
  }
]
private_subnet_details = [
  {
    "arn" = "arn:aws:ec2:us-east-1:xxxxxxxxx:subnet/subnet-xxxxxxxxx"
    "az" = "us-east-1a"
    "cidr_block" = "10.10.11.0/24"
    "id" = "subnet-xxxxxxxxx"
    "name" = "example-dev-private-subnet-us-east-1a"
  }
]
subnet_count_summary = {
  "private_subnets" = 1
  "public_subnets" = 1
  "total_subnets" = 2
}
```

## 🏷️ Resource Naming

Resources will be named using the pattern:
- **VPC**: `example-dev-vpc`
- **Public Subnet**: `example-dev-public-subnet-us-east-1a`
- **Private Subnet**: `example-dev-private-subnet-us-east-1a`
- **Internet Gateway**: `example-dev-igw`
- **Route Tables**: `example-dev-public-rt`, `example-dev-private-rt`

## 🔒 Security Features

- **Public Subnet**: Has internet access through Internet Gateway
- **Private Subnet**: No internet access, suitable for internal services
- **Route Tables**: Properly configured for security isolation
- **Tags**: Consistent tagging with project and environment information

## 🧹 Cleanup

To destroy the infrastructure:

```bash
terraform destroy
```

## 💡 Use Cases

This basic configuration is ideal for:
- **Development environments**
- **Testing and proof of concepts**
- **Simple applications with minimal networking requirements**
- **Learning Terraform and AWS VPC concepts**

## 🔄 Next Steps

After mastering this basic example, consider:
- **[Advanced Example](../advanced/)** - Multi-subnet, multi-AZ configuration
- **[Terragrunt Example](../terragrunt-example/)** - Advanced infrastructure management
- **Customizing subnet CIDRs** for your specific network requirements
- **Adding more availability zones** for high availability

## 📚 Related Documentation

- [Main Module README](../../README.md)
- [Terraform Documentation](https://www.terraform.io/docs)
- [AWS VPC Documentation](https://docs.aws.amazon.com/vpc/)

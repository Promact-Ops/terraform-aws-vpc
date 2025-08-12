output "vpc_id" {
  description = "ID of the VPC"
  value       = aws_vpc.main.id
}

output "vpc_cidr_block" {
  description = "CIDR block of the VPC"
  value       = aws_vpc.main.cidr_block
}

output "vpc_arn" {
  description = "ARN of the VPC"
  value       = aws_vpc.main.arn
}

output "public_subnet_ids" {
  description = "IDs of all public subnets"
  value       = aws_subnet.public[*].id
}

output "public_subnet_cidr_blocks" {
  description = "CIDR blocks of all public subnets"
  value       = aws_subnet.public[*].cidr_block
}

output "public_subnet_arns" {
  description = "ARNs of all public subnets"
  value       = aws_subnet.public[*].arn
}

output "public_subnet_details" {
  description = "Detailed information about all public subnets"
  value = [
    for i, subnet in aws_subnet.public : {
      id         = subnet.id
      cidr_block = subnet.cidr_block
      az         = subnet.availability_zone
      arn        = subnet.arn
      name       = subnet.tags["Name"]
    }
  ]
}

output "private_subnet_ids" {
  description = "IDs of all private subnets"
  value       = aws_subnet.private[*].id
}

output "private_subnet_cidr_blocks" {
  description = "CIDR blocks of all private subnets"
  value       = aws_subnet.private[*].cidr_block
}

output "private_subnet_arns" {
  description = "ARNs of all private subnets"
  value       = aws_subnet.private[*].arn
}

output "private_subnet_details" {
  description = "Detailed information about all private subnets"
  value = [
    for i, subnet in aws_subnet.private : {
      id         = subnet.id
      cidr_block = subnet.cidr_block
      az         = subnet.availability_zone
      arn        = subnet.arn
      name       = subnet.tags["Name"]
    }
  ]
}

output "internet_gateway_id" {
  description = "ID of the internet gateway"
  value       = aws_internet_gateway.main.id
}

output "public_route_table_id" {
  description = "ID of the public route table"
  value       = aws_route_table.public.id
}

output "private_route_table_id" {
  description = "ID of the private route table"
  value       = aws_route_table.private.id
}

output "subnet_count_summary" {
  description = "Summary of subnet counts"
  value = {
    public_subnets  = length(var.public_subnets)
    private_subnets = length(var.private_subnets)
    total_subnets   = length(var.public_subnets) + length(var.private_subnets)
  }
}

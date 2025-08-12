# Output VPC information
output "vpc_id" {
  description = "VPC ID"
  value       = module.vpc.vpc_id
}

output "vpc_cidr" {
  description = "VPC CIDR block"
  value       = module.vpc.vpc_cidr_block
}

output "public_subnet_ids" {
  description = "Public subnet IDs"
  value       = module.vpc.public_subnet_ids
}

output "private_subnet_ids" {
  description = "Private subnet IDs"
  value       = module.vpc.private_subnet_ids
}

output "public_subnet_details" {
  description = "Detailed information about public subnets"
  value       = module.vpc.public_subnet_details
}

output "private_subnet_details" {
  description = "Detailed information about private subnets"
  value       = module.vpc.private_subnet_details
}

output "internet_gateway_id" {
  description = "Internet Gateway ID"
  value       = module.vpc.internet_gateway_id
}

output "route_table_ids" {
  description = "Route table IDs"
  value = {
    public  = module.vpc.public_route_table_id
    private = module.vpc.private_route_table_id
  }
}

output "subnet_count_summary" {
  description = "Summary of subnet counts"
  value       = module.vpc.subnet_count_summary
}

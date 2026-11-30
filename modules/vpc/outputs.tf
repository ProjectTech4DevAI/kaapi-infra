output "vpc_id" {
  description = "ID of the VPC"
  value       = aws_vpc.this.id
}

output "vpc_cidr_block" {
  description = "IPv4 CIDR block of the VPC"
  value       = aws_vpc.this.cidr_block
}

output "public_subnet_ids" {
  description = "Public subnet IDs, by short name"
  value       = module.public_subnets.subnet_ids
}

output "private_subnet_ids" {
  description = "Private subnet IDs, by short name"
  value       = module.private_subnets.subnet_ids
}

output "internet_gateway_id" {
  description = "ID of the Internet Gateway (null when there are no public subnets)"
  value       = one(module.internet_gateway[*].id)
}

output "public_route_table_id" {
  description = "ID of the public route table (null when there are no public subnets)"
  value       = one(module.public_route_table[*].id)
}

output "private_route_table_id" {
  description = "ID of the private route table (null when there are no private subnets)"
  value       = one(module.private_route_table[*].id)
}

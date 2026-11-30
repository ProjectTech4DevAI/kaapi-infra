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
  value       = { for key, s in aws_subnet.public : key => s.id }
}

output "private_subnet_ids" {
  description = "Private subnet IDs, by short name"
  value       = { for key, s in aws_subnet.private : key => s.id }
}

output "internet_gateway_id" {
  description = "ID of the Internet Gateway (null when there are no public subnets)"
  value       = one(aws_internet_gateway.this[*].id)
}

output "public_route_table_id" {
  description = "ID of the public route table (null when there are no public subnets)"
  value       = one(aws_route_table.public[*].id)
}

output "private_route_table_id" {
  description = "ID of the private route table (null when there are no private subnets)"
  value       = one(aws_route_table.private[*].id)
}

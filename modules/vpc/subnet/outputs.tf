output "subnet_ids" {
  description = "Subnet IDs, by short name"
  value       = { for key, s in aws_subnet.this : key => s.id }
}

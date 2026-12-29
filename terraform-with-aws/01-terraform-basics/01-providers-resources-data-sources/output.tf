output "vpc_id" {
  description = "ID of the default VPC"
  value       = data.aws_vpc.existing.id
}

output "vpc_cidr" {
  description = "CIDR block of the default VPC"
  value       = data.aws_vpc.existing.cidr_block
}
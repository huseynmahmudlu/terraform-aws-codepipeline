output "vpc_id" {
  description = "Yaradilan VPC ID"
  value       = aws_vpc.lab5_vpc.id
}

output "subnet_id" {
  description = "Yaradilan Subnet ID"
  value       = aws_subnet.lab5_subnet.id
}

output "security_group_id" {
  description = "Yaradilan Security Group ID"
  value       = aws_security_group.lab5_sg.id
}

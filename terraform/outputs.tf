
output "vpc_id" {
  description = "ID of the Secure AWS VPC"
  value       = aws_vpc.main.id
}

output "vpc_cidr_block" {
  description = "CIDR block of the Secure AWS VPC"
  value       = aws_vpc.main.cidr_block
}

output "ec2_instance_id" {
  description = "ID of the EC2 web server"
  value       = aws_instance.web.id
}

output "ec2_public_ip" {
  description = "Public IP of the EC2 web server"
  value       = aws_instance.web.public_ip
}

output "ec2_private_ip" {
  description = "Private IP of the EC2 web server"
  value       = aws_instance.web.private_ip
}


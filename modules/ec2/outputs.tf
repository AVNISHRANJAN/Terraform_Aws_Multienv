
output "ec2_public_ip" {
  description = "Public IP addresses for the EC2 instances."
  value       = aws_instance.my_instance[*].public_ip
}

output "ec2_public_dns" {
  description = "Public DNS names for the EC2 instances."
  value       = aws_instance.my_instance[*].public_dns
}

output "instance_ids" {
  description = "EC2 instance IDs."
  value       = aws_instance.my_instance[*].id
}

output "key_pair_name" {
  description = "Name of the EC2 key pair."
  value       = aws_key_pair.my_key_pair.key_name
}

output "security_group_id" {
  description = "ID of the EC2 security group."
  value       = aws_security_group.my_security_group.id
}

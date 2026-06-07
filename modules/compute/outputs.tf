output "instance_id" {
  description = "EC2 instance ID"
  value       = aws_instance.web.id
}

output "instance_public_ip" {
  description = "Public IP"
  value       = aws_instance.web.public_ip
}

output "instance_private_ip" {
  description = "Private IP"
  value       = aws_instance.web.private_ip
}

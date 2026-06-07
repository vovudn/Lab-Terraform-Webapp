output "vpc_id" {
  description = "VPC ID"
  value       = module.networking.vpc_id
}

output "ec2_public_ip" {
  description = "EC2 public IP"
  value       = module.compute.instance_public_ip
}

output "ec2_instance_id" {
  description = "EC2 instance ID"
  value       = module.compute.instance_id
}

output "rds_endpoint" {
  description = "RDS endpoint"
  value       = module.database.db_endpoint
  sensitive   = true
}

output "s3_bucket_name" {
  description = "S3 bucket name"
  value       = module.storage.bucket_name
}

output "ssh_command" {
  description = "SSH command"
  value       = "ssh -i key.pem ec2-user@${module.compute.instance_public_ip}"
}

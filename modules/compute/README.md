# Compute Module

Module triển khai EC2 Web Server trong Public Subnet.

## Resources
- EC2 Instance (Amazon Linux 2)
- Apache HTTP Server

## Variables
- `project_name`: Tên project
- `instance_type`: EC2 instance type
- `subnet_id`: Public subnet ID
- `security_group_id`: EC2 security group ID

## Outputs
- `instance_id`: EC2 instance ID
- `instance_public_ip`: Public IP
- `instance_private_ip`: Private IP

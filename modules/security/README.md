# Security Module

Module triển khai Security Groups cho EC2 và RDS.

## Resources
- EC2 Security Group (HTTP/SSH)
- RDS Security Group (MySQL từ EC2)

## Variables
- `project_name`: Tên project
- `vpc_id`: VPC ID

## Outputs
- `ec2_security_group_id`: EC2 security group ID
- `rds_security_group_id`: RDS security group ID

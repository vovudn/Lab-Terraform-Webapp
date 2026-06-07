# Networking Module

Module triển khai VPC với Public và Private Subnet.

## Resources
- VPC
- Internet Gateway
- Public Subnet (cho Web Server)
- Private Subnet (cho RDS)
- Route Tables

## Variables
- `project_name`: Tên project
- `vpc_cidr`: VPC CIDR block
- `public_subnet_cidr`: Public subnet CIDR
- `private_subnet_cidr`: Private subnet CIDR

## Outputs
- `vpc_id`: VPC ID
- `public_subnet_id`: Public subnet ID
- `private_subnet_id`: Private subnet ID

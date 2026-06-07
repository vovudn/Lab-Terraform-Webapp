# Web App Infrastructure on AWS

Terraform code triển khai Web App trên AWS với kiến trúc hoàn chỉnh.

## Kiến Trúc

```
Internet
   |
   v
[Internet Gateway]
   |
   +-- Public Subnet (10.0.1.0/24)
   |     |
   |     +-- EC2 Web Server (Apache)
   |           - Port 80 (HTTP)
   |           - Port 22 (SSH)
   |
   +-- Private Subnet (10.0.2.0/24)
         |
         +-- RDS MySQL
               - Port 3306 (chỉ từ EC2)
```

## Các Thành Phần

1. **Backend State**: S3 + DynamoDB lock
2. **VPC Module**: Public + Private Subnet
3. **EC2 Module**: Web Server (Apache)
4. **RDS Module**: MySQL Database
5. **S3 Module**: Static Assets Storage
6. **Security Groups**: EC2 (HTTP/SSH), RDS (MySQL từ EC2)

## Cấu Trúc File

```
.
├── terraform.tf          # Backend config + required providers
├── providers.tf          # AWS provider config
├── variables.tf          # Root variables
├── main.tf               # Module calls
├── outputs.tf            # Root outputs
└── modules/
    ├── networking/       # VPC, subnets, routing
    ├── security/         # Security groups
    ├── compute/          # EC2 instances
    ├── database/         # RDS MySQL
    └── storage/          # S3 buckets
```

## Sử Dụng

### 1. Tạo Backend Resources (một lần duy nhất)

```bash
# Tạo S3 bucket cho state
aws s3api create-bucket \
  --bucket my-terraform-state-bucket-unique-12345 \
  --region us-east-1

# Enable versioning
aws s3api put-bucket-versioning \
  --bucket my-terraform-state-bucket-unique-12345 \
  --versioning-configuration Status=Enabled

# Tạo DynamoDB table cho state lock
aws dynamodb create-table \
  --table-name terraform-state-lock \
  --attribute-definitions AttributeName=LockID,AttributeType=S \
  --key-schema AttributeName=LockID,KeyType=HASH \
  --billing-mode PAY_PER_REQUEST \
  --region us-east-1
```

### 2. Deploy Infrastructure

```bash
# Initialize
terraform init

# Plan
terraform plan

# Apply
terraform apply
```

### 3. Variables

Tạo file `terraform.tfvars`:

```hcl
aws_region          = "us-east-1"
project_name        = "webapp"
vpc_cidr            = "10.0.0.0/16"
public_subnet_cidr  = "10.0.1.0/24"
private_subnet_cidr = "10.0.2.0/24"
instance_type       = "t2.micro"
db_username         = "admin"
db_password         = "YourSecurePassword123!"
db_name             = "appdb"
```

## Outputs

```bash
terraform output        # Xem tất cả outputs
terraform output -json  # JSON format
```

## Security Notes

- RDS chỉ accept traffic từ EC2 Security Group
- EC2 mở port 80 (HTTP) và 22 (SSH) từ internet
- Backend state được encrypt trong S3
- Database credentials sensitive

## Clean Up

```bash
terraform destroy
```

## Requirements

- Terraform >= 1.0
- AWS CLI configured
- AWS Account với appropriate permissions

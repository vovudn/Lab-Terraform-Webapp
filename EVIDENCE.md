# Evidence - Triển Khai Web App trên AWS

![VPC](./assets/webapp.png)
---

## Yêu Cầu Đã Thực Hiện

### 1. Backend State Management 
- **S3 Bucket**: `terraform-state-webapp-apoz6j8a`
- **DynamoDB Table**: `terraform-state-lock`
- **State Encryption**: Enabled

### 2. VPC Architecture 
- **VPC CIDR**: `10.0.0.0/16`
- **Public Subnet**: `10.0.1.0/24` (cho Web Server)
- **Private Subnets**: `10.0.2.0/24`, `10.0.3.0/24` (cho RDS, 2 AZs)

### 3. EC2 Web Server 
- **Instance Type**: t2.micro
- **AMI**: Amazon Linux 2
- **Location**: Public Subnet
- **Ports**: 80 (HTTP), 22 (SSH)
- **Web Server**: Apache HTTP Server

### 4. RDS MySQL 
- **Engine**: MySQL 8.0
- **Instance Class**: db.t3.micro
- **Location**: Private Subnets (Multi-AZ capable)
- **Public Access**: Disabled

### 5. S3 Bucket 
- **Purpose**: Static assets storage
- **Naming**: `webapp-static-assets-<random>`

### 6. Security Groups 
- **EC2 Security Group**: HTTP (80), SSH (22) from internet
- **RDS Security Group**: MySQL (3306) only from EC2 Security Group

### 7. File Structure 
- `providers.tf`: AWS provider configuration
- `terraform.tf`: Backend + required providers
- `variables.tf`: Input variables
- `main.tf`: Module orchestration
- `outputs.tf`: Infrastructure outputs

---


### 1. VPC Configuration

![VPC](./assets/vpc.png)

---

### 2. EC2 Web Server

![EC2 Instance](./assets/ec2.png)

---

### 3. EC2 Security Group

![EC2 Security Group](./assets/sg-ec2.png)

---

### 4. RDS MySQL Database

![RDS Instance](./assets/rds.png)

---

### 5. RDS Security Group

![RDS Security Group](./assets/sg-rds.png)

---

### 6. S3 Bucket

![S3 Bucket](./assets/s3.png)


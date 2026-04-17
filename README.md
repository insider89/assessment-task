# MugglePay Infrastructure

AWS infrastructure for NovaCart e-commerce platform, built with Terraform.

## Architecture

- **VPC** — `192.168.0.0/16` with 2 public and 2 private subnets across `us-east-2a` and `us-east-2b`
- **ALB** — Application Load Balancer in public subnets, HTTP listener on port 80
- **Compute** — Auto Scaling Group (1–3 instances), t3.micro with Amazon Linux 2023 running Nginx
- **Database** — PostgreSQL 17 RDS (db.t3.micro) in private subnets, no public access

## Usage

```bash
terraform init
terraform plan
terraform apply
```

State is stored remotely in S3 (`amzn-mugglepay-candidate-bucket`).

## File Structure

| File | Purpose |
|---|---|
| `vpc.tf` | VPC, subnets, NAT gateway |
| `alb.tf` | Application Load Balancer, target group, ALB security group |
| `compute.tf` | Launch Template, ASG, EC2 security group |
| `rds.tf` | PostgreSQL RDS, database security group |
| `backend.tf` | S3 remote state configuration |
| `output.tf` | Terraform outputs |

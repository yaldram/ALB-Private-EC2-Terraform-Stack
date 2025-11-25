# ALB + Private EC2 Terraform Stack

![aws-image](high_availability_web_tier.png)

This module deploys a highly available web tier by placing an Internet-facing Application Load Balancer in public subnets while keeping the Amazon Linux 2 application servers inside private subnets. Traffic flows public → ALB security group → EC2 security group, and instances gain outbound Internet access through NAT gateways. Each resource inherits shared tags via `locals.tf`.

## What Gets Created
- VPC with DNS support, two public subnets, and two private subnets across distinct AZs
- Internet gateway, per-AZ route tables, and NAT gateways tied to Elastic IPs
- Application Load Balancer, HTTP listener, target group, and health checks
- Auto-counted EC2 instances (default `t3.micro`) launched in private subnets with user data and SSM-ready IAM profile
- Security groups limiting inbound exposure to the ALB while allowing outbound traffic
- Outputs for the ALB DNS name plus instance IDs and private IPs

## Prerequisites
- Terraform `>= 1.0`
- AWS provider `~> 5.0`
- AWS credentials with rights to create networking, compute, IAM, and EIP resources

## How to Use
1. Set any variable overrides in `terraform.tfvars` or via CLI flags (e.g., `region`, `project_name`, `environment`, CIDR blocks, `instance_type`).
2. Initialize the working directory:
   ```bash
   terraform init
   ```
3. Review the plan:
   ```bash
   terraform plan -out=tfplan
   ```
4. Apply when ready:
   ```bash
   terraform apply tfplan
   ```
5. Fetch the ALB endpoint and instance metadata from the Terraform outputs once the apply succeeds.

## Customization Tips
- Adjust subnet CIDRs in `variables.tf` to fit your network layout.
- Update `userdata.sh` to install or configure your application stack.
- Extend `security.tf` to open additional ports or to peer with other security groups as needed.

Destroy the stack with `terraform destroy` when you no longer need the environment.


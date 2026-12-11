# Terraform File Structure - AWS VPC Stack

## 1. Overview

This folder demonstrates a clean multi-file Terraform layout provisioning an AWS VPC networking foundation: a VPC, Public Subnet, Internet Gateway, Public Route Table, and Route Table Association.

## 2. Files in this Folder

| File | Purpose |
|---|---|
| `version.tf` | Pins Terraform `>= 1.12.0` and `hashicorp/aws` `~> 6.0` |
| `provider.tf` | Configures `provider "aws"` with `region = var.aws_region` |
| `veriables.tf` | Declares input variables (`aws_region`, `environment`, `project_name`, `vpc_cidr`, `public_subnet_cidr`, `availability_zone`) |
| `terraform.tfvars` | Sets `dev` values in `ap-south-1` (`10.0.0.0/16` VPC, `10.0.1.0/24` subnet) |
| `locals.tf` | Computes standardized resource names (`<project>-<env>-*`) and `common_tags` |
| `main.tf` | Creates `aws_vpc.main`, `aws_subnet.public`, `aws_internet_gateway.main`, `aws_route_table.public`, and `aws_route_table_association.public` |
| `outputs.tf` | Exposes `vpc_id`, `vpc_name`, `vpc_cidr`, `public_subnet_id`, `internet_gateway_id`, `route_table_id`, and `common_tags` |
| `.terraform.lock.hcl` | Locks exact `hashicorp/aws` provider checksums |

## 3. Architecture Created by `main.tf`

1. **VPC (`aws_vpc.main`)**: Creates `10.0.0.0/16` with DNS support and DNS hostnames enabled.
2. **Public Subnet (`aws_subnet.public`)**: Creates `10.0.1.0/24` in `ap-south-1a` with `map_public_ip_on_launch = true`.
3. **Internet Gateway (`aws_internet_gateway.main`)**: Attaches internet connectivity to the VPC.
4. **Public Route Table (`aws_route_table.public`)**: Routes `0.0.0.0/0` to the Internet Gateway.
5. **Route Table Association (`aws_route_table_association.public`)**: Associates the public subnet with the public route table.

## 4. Important Commands

```bash
# Authenticate AWS CLI first
aws sts get-caller-identity

# Initialize providers and verify formatting/syntax
terraform init
terraform fmt -check
terraform validate

# Preview and deploy infrastructure
terraform plan
terraform apply

# Inspect outputs
terraform output

# Clean up all created AWS resources
terraform destroy
```

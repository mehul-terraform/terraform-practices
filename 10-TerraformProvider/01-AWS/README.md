# AWS Provider (`provider.tf`)

## 1. What is the AWS Provider?

The `aws` provider (`hashicorp/aws`) enables Terraform to create and manage Amazon Web Services resources such as VPCs, EC2 instances, S3 buckets, IAM roles, and EKS clusters.

## 2. Files in this Folder

`provider.tf`:

```hcl
provider "aws" {
  region = us-east-1
}
```

> **Note:** String values in HCL must be enclosed in double quotes (`region = "us-east-1"`). Update `us-east-1` to `"us-east-1"` (or `var.aws_region`) before running `terraform init` / `terraform validate`.

`.terraform.lock.hcl`: Records the locked `hashicorp/aws` provider version and verification hashes.

## 3. Multi-Region Provider Example (`alias`)

```hcl
provider "aws" {
  region = "us-east-1"
}

provider "aws" {
  alias  = "mumbai"
  region = "ap-south-1"
}
```

## 4. Important Commands

```bash
terraform init
terraform validate
terraform providers
terraform init -upgrade
```

# Terraform Variable Example 2

## 1. Overview

This example demonstrates defining multiple input variables (`first_block` and `second_block`) in `variable.tf` and consuming them in separate configuration files (`first.tf` and `second.tf`).

## 2. Files in this Folder

`variable.tf`:

```hcl
variable "first_block" {}

variable "second_block" {}
```

`first.tf`:

```hcl
output "first_block" {
  value = var.first_block
}
```

`second.tf`:

```hcl
output "second_block" {
  value = var.second_block
}
```

## 3. How does it work?

1. Terraform loads `variable.tf`, `first.tf`, and `second.tf` together as a single module.
2. Neither variable has a `default`, so Terraform asks for both values interactively if not supplied via CLI flags or `.tfvars`.
3. You can pass multiple `-var` flags in a single command to satisfy all variables.

## 4. Important Commands

```bash
# Initialize directory
terraform init

# Plan with interactive prompts
terraform plan

# Pass both variables via CLI
terraform plan -var="first_block=Hello" -var="second_block=Terraform"
terraform apply -var="first_block=Hello" -var="second_block=Terraform" -auto-approve
```

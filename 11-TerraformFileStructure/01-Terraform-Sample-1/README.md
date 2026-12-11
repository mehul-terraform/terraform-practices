# Terraform File Structure - Sample 1

## 1. Overview

This sample demonstrates the minimal four-file Terraform layout connecting `variables.tf`, `terraform.tfvars`, `main.tf` (`locals`), and `output.tf` without needing any cloud provider.

## 2. Files in this Folder

`variables.tf`:

```hcl
variable "value" {
  type = string
}
```

`terraform.tfvars`:

```hcl
value = "user1"
```

`main.tf`:

```hcl
locals {
  value = var.value
}
```

`output.tf`:

```hcl
output "locals_value" {
  value = local.value
}
```

## 3. Data Flow

`terraform.tfvars` (`"user1"`) -> `var.value` (`variables.tf`) -> `local.value` (`main.tf`) -> `output "locals_value"` (`output.tf`).

## 4. Important Commands

```bash
terraform init
terraform plan
terraform apply -auto-approve
terraform output locals_value
```

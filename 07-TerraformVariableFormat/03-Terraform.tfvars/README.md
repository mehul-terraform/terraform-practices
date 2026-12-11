# `terraform.tfvars` vs `*.auto.tfvars` Precedence

## 1. Overview

This folder contains both `terraform.tfvars` (`username = "user1"`) and `dev.auto.tfvars` (`username = "myuser1"`). Terraform auto-loads both files, and **`.auto.tfvars` has higher precedence** than `terraform.tfvars`.

## 2. Files in this Folder

`variable.tf`:

```hcl
variable "username" {
  type = string
}
```

`terraform.tfvars`:

```hcl
username = "user1"
```

`dev.auto.tfvars`:

```hcl
username = "myuser1"
```

`username.tf`:

```hcl
output "username" {
  value = var.username
}
```

## 3. Expected Output

Because `dev.auto.tfvars` overrides `terraform.tfvars`, the resolved output is:

```text
username = "myuser1"
```

## 4. Important Commands

```bash
terraform init

# Shows username = "myuser1" (from dev.auto.tfvars)
terraform plan

# Override both files using -var on the CLI
terraform plan -var="username=cli_user"
```

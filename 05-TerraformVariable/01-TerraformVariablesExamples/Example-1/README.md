# Terraform Variable Example 1

## 1. Overview

This example declares a single input variable (`username`) without a `default` value or `type` constraint and outputs it through `username.tf`.

## 2. Files in this Folder

`variable.tf`:

```hcl
variable "username" {}
```

`username.tf`:

```hcl
output "username" {
  value = var.username
}
```

## 3. How does it work?

1. `variable "username" {}` registers an input variable named `username`.
2. Because no `default` is defined, Terraform prompts you to enter `var.username` during `terraform plan` or `terraform apply` unless passed on the CLI.
3. `output "username"` displays the resolved value of `var.username`.

## 4. Important Commands

```bash
# Initialize directory
terraform init

# Interactive prompt for var.username
terraform plan

# Pass variable non-interactively
terraform plan -var="username=user1"
terraform apply -var="username=user1" -auto-approve
```

# Terraform Variables Examples

## 1. Overview

This folder demonstrates foundational input variable usage in Terraform—from declaring a single unassigned variable to wiring multiple variables across separate `.tf` files.

## 2. Examples Included

| Folder | Description | Files |
|---|---|---|
| `Example-1` | Single `variable "username"` referenced in `username.tf` | `variable.tf`, `username.tf` |
| `Example-2` | Two variables (`first_block`, `second_block`) across multiple output files | `variable.tf`, `first.tf`, `second.tf` |

## 3. How Variables Work

1. Declare inputs with `variable "<name>" {}` in `variable.tf`.
2. Reference inputs anywhere in the same module using `var.<name>`.
3. Provide values via interactive prompt, `-var`, `terraform.tfvars`, or `TF_VAR_<name>`.

## 4. Important Commands

```bash
# Run plan (Terraform prompts for missing variable values)
terraform plan

# Provide value via CLI flag
terraform plan -var="username=user1"
```

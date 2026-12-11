# Terraform File Structure

## 1. Why Organize Terraform into Standard Files?

Splitting Terraform code into well-known files makes projects easier to navigate, review, and scale across teams. Every Terraform engineer immediately knows where to find version constraints, inputs, locals, core resources, and outputs.

## 2. Standard File Roles

| File | Responsibility |
|---|---|
| `versions.tf` | Terraform CLI version and `required_providers` constraints |
| `provider.tf` | Provider blocks (`aws`, `azurerm`, `google`) and regions/aliases |
| `variables.tf` | Input `variable` declarations, types, defaults, and validations |
| `terraform.tfvars` | Concrete variable values for an environment (or `.tfvars` per env) |
| `locals.tf` | Computed local values (`locals {}`), naming conventions, common tags |
| `main.tf` | Primary `resource` and `data` blocks |
| `outputs.tf` | Exported `output` values |

## 3. Examples in this Folder

| Folder | Description |
|---|---|
| `01-Terraform-Sample-1` | Minimal multi-file structure using `locals`, `variables`, `terraform.tfvars`, and `output` |
| `02-Terraform-AWS` | Complete AWS VPC networking stack organized across 7 standard files |
| `03-Terraform-Azure` | Blueprint directory for an Azure multi-file Terraform structure |

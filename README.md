# Terraform Practices

## 1. Overview

This repository is a hands-on guide for learning **Terraform** (Infrastructure as Code) from installation and basic HCL blocks to variables, built-in functions, provider configurations, and structured multi-file cloud deployments.

## 2. Repository Structure

| Folder | Topic |
|---|---|
| `01-TerraformInstallation` | Installing Terraform on Linux, Windows, and macOS |
| `02-TerraformHelloWord` | First `output` block example (`hello.tf`) |
| `03-TerraformInJSON` | Writing Terraform configurations in JSON (`.tf.json`) |
| `04-TerraformMultiBLock` | Splitting configuration across multiple `.tf` files |
| `05-TerraformVariable` | Input variables, defaults, `list`, and `map` types |
| `06-TerraformFunctions` | Built-in string, number, collection, and date/time functions |
| `07-TerraformVariableFormat` | `TF_VAR_*`, `.tfvars`, `.auto.tfvars`, and `-var-file` |
| `08-TerraformConfig` | Cloud provider setup and CLI authentication for AWS, Azure, and GCP |
| `09-TerraformVersions` | Pinning Terraform CLI and provider versions (`versions.tf`) |
| `10-TerraformProvider` | Configuring `provider` blocks for AWS, Azure, and GCP |
| `11-TerraformFileStructure` | Standard production file layouts (`main.tf`, `variables.tf`, `outputs.tf`, `locals.tf`) |

## 3. Core Terraform Workflow

1. Write `.tf` configuration files in a working directory.
2. Run `terraform init` to initialize the working directory and download providers.
3. Run `terraform validate` and `terraform fmt` to verify syntax and formatting.
4. Run `terraform plan` to preview execution changes.
5. Run `terraform apply` to create or update infrastructure.
6. Run `terraform destroy` when cleaning up resources.

## 4. Essential Commands

```bash
# Check installed Terraform version
terraform version

# Initialize directory and download providers
terraform init

# Format and validate configuration
terraform fmt -recursive
terraform validate

# Preview and apply changes
terraform plan
terraform apply

# Destroy managed infrastructure
terraform destroy
```

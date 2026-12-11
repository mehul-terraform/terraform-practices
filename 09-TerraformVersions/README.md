# Terraform Versions (`versions.tf`)

## 1. What is Version Pinning in Terraform?

The `terraform {}` settings block in `versions.tf` specifies two constraints:
- `required_version`: Which versions of the **Terraform CLI** are permitted to run the configuration.
- `required_providers`: Which **provider plugins** (source registry path and version constraints) are required.

## 2. Why Pin Versions?

Pinning Terraform and provider versions prevents unexpected breaking changes when HashiCorp or cloud providers release new major versions, ensuring consistent behavior across developer machines and CI/CD pipelines.

## 3. Files in this Folder

`versions.tf`:

```hcl
terraform {
  required_version = ">= 1.12.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}
```

- `.terraform.lock.hcl`: Locks the exact provider version (`hashicorp/aws`) resolved during `terraform init`.

## 4. Common Version Constraint Operators

| Operator | Meaning | Example |
|---|---|---|
| `=` | Exact version only | `= 1.12.0` |
| `>=` | Minimum version | `>= 1.12.0` |
| `!=` | Exclude a version | `!= 6.1.0` |
| `~>` | Pessimistic constraint (allows rightmost version component to increment) | `~> 6.0` (allows `6.x`, blocks `7.0`) |

## 5. Important Commands

```bash
# Initialize and generate/verify .terraform.lock.hcl
terraform init

# Upgrade locked provider versions within constraints
terraform init -upgrade

# Inspect current Terraform and provider versions
terraform version
```

# Terraform Variable Formats & Precedence

## 1. Overview

Terraform supports multiple ways to supply input variable values without editing `.tf` files: environment variables (`TF_VAR_*`), `terraform.tfvars`, `*.auto.tfvars`, and explicit `-var-file` CLI flags.

## 2. Subfolders in this Directory

| Folder | Mechanism | Auto-loaded? |
|---|---|---|
| `01-TF_VAR` | Environment variables (`TF_VAR_username`) | Yes (from shell environment) |
| `02-Auto.tfvars` | `*.auto.tfvars` (`dev.auto.tfvars`) | Yes (automatically) |
| `03-Terraform.tfvars` | `terraform.tfvars` vs `*.auto.tfvars` precedence | Yes (`*.auto.tfvars` overrides `terraform.tfvars`) |
| `04-VAR-FILE` | Explicit `-var-file="dev.tfvars"` CLI flag | No (must pass flag) |
| `05-MultiEnviroment` | Separate `.tfvars` per environment (`dev`, `stage`, `prod`) | No (pass `-var-file`) |

## 3. Precedence Order (Lowest to Highest)

1. `default` value in `variable` block
2. Environment variables (`TF_VAR_<name>`)
3. `terraform.tfvars` (or `terraform.tfvars.json`)
4. `*.auto.tfvars` / `*.auto.tfvars.json` (in alphabetical order)
5. `-var` and `-var-file` command-line flags (later flags override earlier ones)

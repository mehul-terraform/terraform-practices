# Azure Provider (`azurerm`)

## 1. What is the Azure Provider?

The `azurerm` provider (`hashicorp/azurerm`) manages Microsoft Azure infrastructure resources including Resource Groups, Virtual Networks, AKS clusters, Storage Accounts, and Virtual Machines.

## 2. Recommended `provider.tf` & `versions.tf` Configuration

```hcl
terraform {
  required_version = ">= 1.12.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }
}

provider "azurerm" {
  features {}
}
```

> **Important:** The `features {}` block is **required** inside `provider "azurerm"`, even when left empty, to customize behavior for resource deletion (such as Key Vault soft-delete purge or VM OS disk deletion).

## 3. Important Commands

```bash
az login
terraform init
terraform validate
terraform plan
```

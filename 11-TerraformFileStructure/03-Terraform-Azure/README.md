# Terraform File Structure - Azure Blueprint

## 1. Overview

This folder serves as the Azure counterpart to `02-Terraform-AWS`, outlining the standard multi-file Terraform layout for deploying an Azure Resource Group and Virtual Network (`azurerm_virtual_network` + `azurerm_subnet`).

## 2. Recommended File Layout

| File | Contents |
|---|---|
| `versions.tf` | `required_version` and `hashicorp/azurerm` (`~> 4.0`) |
| `provider.tf` | `provider "azurerm" { features {} }` |
| `variables.tf` | `location`, `environment`, `project_name`, `vnet_cidr`, `subnet_cidr` |
| `terraform.tfvars` | Environment-specific values (e.g., `location = "Central India"`) |
| `locals.tf` | Naming conventions (`<project>-<env>-rg`, `<project>-<env>-vnet`) and `common_tags` |
| `main.tf` | `azurerm_resource_group`, `azurerm_virtual_network`, `azurerm_subnet` |
| `outputs.tf` | Resource Group name/ID, VNet ID, Subnet ID |

## 3. Starter `main.tf` Reference

```hcl
resource "azurerm_resource_group" "main" {
  name     = local.rg_name
  location = var.location
  tags     = local.common_tags
}

resource "azurerm_virtual_network" "main" {
  name                = local.vnet_name
  address_space       = [var.vnet_cidr]
  location            = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name
  tags                = local.common_tags
}

resource "azurerm_subnet" "public" {
  name                 = local.subnet_name
  resource_group_name  = azurerm_resource_group.main.name
  virtual_network_name = azurerm_virtual_network.main.name
  address_prefixes     = [var.subnet_cidr]
}
```

## 4. Important Commands

```bash
az login
terraform init
terraform validate
terraform plan
terraform apply
terraform destroy
```

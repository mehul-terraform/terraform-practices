# Azure Configuration for Terraform

## 1. Overview

The Terraform Azure Resource Manager (`azurerm`) provider authenticates via the Azure CLI for local development or via Service Principal / Managed Identity / OIDC in automated CI/CD pipelines.

## 2. Setup Steps

### Option A: Local Development via Azure CLI

```bash
# Log in interactively
az login

# List available subscriptions
az account list --output table

# Set the active subscription
az account set --subscription "<SUBSCRIPTION_ID_OR_NAME>"

# Verify current context
az account show
```

### Option B: Service Principal via Environment Variables

```bash
export ARM_CLIENT_ID="<app-id>"
export ARM_CLIENT_SECRET="<password>"
export ARM_SUBSCRIPTION_ID="<subscription-id>"
export ARM_TENANT_ID="<tenant-id>"
```

## 3. Verification

```bash
az account show --query "{name:name, id:id, tenantId:tenantId}"
```

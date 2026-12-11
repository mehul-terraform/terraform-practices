# Terraform Providers

## 1. What is a Terraform Provider?

A Terraform provider is a plugin that translates HCL resource definitions into API calls for a specific cloud platform, SaaS tool, or infrastructure service (such as AWS, Azure, GCP, Kubernetes, or GitHub).

## 2. Subfolders in this Directory

| Folder | Provider | Registry Source |
|---|---|---|
| `01-AWS` | Amazon Web Services | `hashicorp/aws` |
| `02-Azure` | Microsoft Azure | `hashicorp/azurerm` |
| `03-GCP` | Google Cloud Platform | `hashicorp/google` |

## 3. How Providers Work

1. Declare the provider source and version in `terraform { required_providers { ... } }`.
2. Configure the provider settings (region, project, subscription, alias) in a `provider "<name>" { ... }` block.
3. Run `terraform init` to download the provider binary into `.terraform/providers/`.
4. Use `alias` inside multiple `provider` blocks when deploying across multiple regions or accounts in the same configuration.

## 4. Important Commands

```bash
# Download configured providers
terraform init

# List providers required by the configuration
terraform providers
```

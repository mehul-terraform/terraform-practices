# Terraform Cloud CLI & Authentication Setup

## 1. Overview

Before Terraform can provision resources in AWS, Azure, or GCP, the local machine or CI/CD runner needs the appropriate cloud CLI installed and authenticated so Terraform providers can obtain credentials.

## 2. Cloud Guides in this Folder

| Folder | Cloud Provider | CLI Tool | Authentication Command |
|---|---|---|---|
| `01-AWS` | Amazon Web Services | `aws` (AWS CLI v2) | `aws configure` / `aws sso login` |
| `02-Azure` | Microsoft Azure | `az` (Azure CLI) | `az login` |
| `03-GCP` | Google Cloud Platform | `gcloud` (Google Cloud SDK) | `gcloud auth application-default login` |

## 3. Security Best Practice

Never hardcode access keys, client secrets, or service account JSON keys inside `.tf` files or commit them to Git. Prefer CLI profiles, environment variables, IAM roles / Managed Identities, or OIDC workload identity federation.

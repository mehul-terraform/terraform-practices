# GCP Provider (`google`)

## 1. What is the GCP Provider?

The `google` provider (`hashicorp/google`) manages Google Cloud Platform resources such as VPC networks, GKE clusters, Compute Engine VMs, Cloud Storage buckets, and IAM bindings.

## 2. Recommended `provider.tf` & `versions.tf` Configuration

```hcl
terraform {
  required_version = ">= 1.12.0"

  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 6.0"
    }
  }
}

provider "google" {
  project = var.project_id
  region  = var.region
  zone    = var.zone
}
```

## 3. Important Commands

```bash
gcloud auth application-default login
terraform init
terraform validate
terraform plan
```

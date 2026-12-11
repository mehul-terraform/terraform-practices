# `upper()` Function - Example 2

## 1. Overview

This example demonstrates `upper(var.username[0])` with a default list `["user1", "user2", "user3"]` in `variable.tf`.

## 2. Files in this Folder

`variable.tf`:

```hcl
variable "username" {
  type    = list(any)
  default = ["user1", "user2", "user3"]
}
```

`username.tf`:

```hcl
output "username" {
  value = upper(var.username[0])
}
```

## 3. Expected Output

```text
username = "USER1"
```

## 4. Important Commands

```bash
terraform init
terraform plan
terraform apply -auto-approve
```

# `join()` Function - Example 3

## 1. Overview

This example demonstrates using a multi-character separator (`" & "`) with `join(" & ", var.username)` to format a list into a readable string.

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
  value = join(" & ", var.username)
}
```

## 3. Expected Output

```text
username = "user1 & user2 & user3"
```

## 4. Important Commands

```bash
terraform init
terraform plan
terraform apply -auto-approve
```

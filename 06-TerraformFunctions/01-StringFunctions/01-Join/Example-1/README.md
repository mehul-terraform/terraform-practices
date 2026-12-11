# `join()` Function - Example 1

## 1. Overview

This example demonstrates `join(",", var.username)` using a `list(any)` variable that has **no default value**, so the list must be supplied at runtime.

## 2. Files in this Folder

`variable.tf`:

```hcl
variable "username" {
  type = list(any)
}
```

`username.tf`:

```hcl
output "username" {
  value = join(",", var.username)
}
```

## 3. How does it work?

1. Terraform validates that `var.username` is a list.
2. `join(",", var.username)` merges all list elements using `,` as the delimiter.
3. Providing `["user1", "user2", "user3"]` produces `"user1,user2,user3"`.

## 4. Important Commands

```bash
terraform init
terraform plan -var='username=["user1","user2","user3"]'
terraform apply -var='username=["user1","user2","user3"]' -auto-approve
```

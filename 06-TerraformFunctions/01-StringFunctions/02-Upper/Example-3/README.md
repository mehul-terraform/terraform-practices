# `upper()` Function - Example 3

## 1. Overview

This example combines a Terraform `for` expression with `upper()` to convert **every** element in a list to uppercase.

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
  value = [for name in var.username : upper(name)]
}
```

## 3. Expected Output

```text
username = [
  "USER1",
  "USER2",
  "USER3",
]
```

## 4. Important Commands

```bash
terraform init
terraform plan
terraform apply -auto-approve
```

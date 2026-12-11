# `upper()` Function - Example 4

## 1. Overview

This example nests `join()` inside `upper()` (`upper(join(" & ", var.username))`) to join all list elements and convert the entire resulting string to uppercase.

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
  value = upper(join(" & ", var.username))
}
```

## 3. Expected Output

```text
username = "USER1 & USER2 & USER3"
```

## 4. Important Commands

```bash
terraform init
terraform plan
terraform apply -auto-approve
```

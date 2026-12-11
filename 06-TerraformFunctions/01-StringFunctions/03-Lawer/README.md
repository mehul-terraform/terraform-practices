# Terraform `lower()` Function

## 1. What is `lower()`?

`lower(string)` converts all cased letters in a string to lowercase. It is commonly used for cloud resources that only permit lowercase names (such as S3 buckets or Azure storage accounts).

## 2. Files in this Folder

`variable.tf`:

```hcl
variable "username" {
  type    = list(any)
  default = ["USER1", "USER2", "USER3"]
}
```

`username.tf`:

```hcl
output "username" {
  value = lower(var.username[0])
}
```

## 3. Expected Output

```text
username = "user1"
```

To convert every item in the list, you can use a `for` expression: `[for u in var.username : lower(u)]`.

## 4. Important Commands

```bash
terraform init
terraform plan
terraform apply -auto-approve
```

# Terraform `title()` Function

## 1. What is `title()`?

`title(string)` converts the first letter of each word in a string to uppercase and leaves subsequent letters unchanged (or lowercase depending on word boundaries). It is useful for formatting display names and human-readable resource tags.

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
  value = title(var.username[0])
}
```

## 3. Expected Output

```text
username = "User1"
```

## 4. Important Commands

```bash
terraform init
terraform plan
terraform apply -auto-approve

# Test multi-word string in console
terraform console
> title("hello terraform world")
"Hello Terraform World"
```

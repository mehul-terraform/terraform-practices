# Terraform `timestamp()` Function

## 1. What is `timestamp()`?

`timestamp()` returns a string representation of the current UTC date and time in RFC 3339 format (for example, `"2026-12-05T10:30:00Z"`). Combined with `formatdate()`, it can output custom date, time, or date-time strings.

## 2. Files in this Folder

`timestamp.tf`:

```hcl
output "current_date" {
  value = formatdate("DD-MM-YYYY", timestamp())
}

output "current_time" {
  value = formatdate("hh:mm:ss", timestamp())
}

output "date_and_time" {
  value = formatdate("DD-MM-YYYY hh:mm:ss", timestamp())
}
```

`variable.tf`:

```hcl
variable "created_at" {
  type = string
}

output "creation_time" {
  value = timestamp()
}
```

> **Note:** In `variable.tf`, `var.created_at` has no `default` value, so Terraform will prompt for it unless passed with `-var="created_at=..."` or given a default. Because `timestamp()` changes on every run, avoid attaching it directly to resource tags unless using `lifecycle { ignore_changes = [tags] }`.

## 3. Important Commands

```bash
terraform init
terraform plan -var="created_at=now"
terraform apply -var="created_at=now" -auto-approve
```

# Terraform `formatdate()` Function

## 1. What is `formatdate()`?

`formatdate(spec, timestamp)` converts an RFC 3339 timestamp string (such as `"2026-12-05T10:30:00Z"`) into a human-readable date or time string defined by `spec`.

## 2. Files in this Folder

`variable.tf`:

```hcl
variable "created_date" {
  type    = string
  default = "2026-12-05T10:30:00Z"
}
```

`formatedate.tf`:

```hcl
output "formatted_date" {
  value = formatdate("DD/MM/YYYY", var.created_date)
}
```

## 3. Expected Output

```text
formatted_date = "05/12/2026"
```

## 4. Important Commands

```bash
terraform init
terraform plan
terraform apply -auto-approve
```

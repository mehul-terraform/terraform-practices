variable "environments" {
  type    = list(string)
  default = ["dev", "uat", "stage", "prod"]
}
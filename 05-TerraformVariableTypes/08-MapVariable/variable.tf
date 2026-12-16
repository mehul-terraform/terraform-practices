variable "employee" {
  type = map(string)

  default = {
    name       = "User1"
    role       = "DevOpsEngineer"
    department = "IT"
    location   = "USA"
  }
}
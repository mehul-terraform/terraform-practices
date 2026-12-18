terraform {
  backend "s3" {
    bucket       = "terraform-tfstate-manage-check"
    key          = "terraform.tfstate"
    region       = "us-east-2"
    encrypt      = true
    use_lockfile = true
  }
}
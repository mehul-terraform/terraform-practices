terraform {
  required_version = "~> 1.12.0"

  backend "s3" {
    bucket       = "terraform-tfstate"
    key          = "dev/terraform.tfstate"
    region       = "us-east-2"
    use_lockfile = true
  }
}
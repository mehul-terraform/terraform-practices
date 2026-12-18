aws_region    = "us-east-2"
ami_id        = "ami-03a112ae6a20795ec"
instance_type = "t2.micro"

instances = {
  dev = {
    name = "terraform-dev-server"
    env  = "Development"
  }

  uat = {
    name = "terraform-uat-server"
    env  = "UAT"
  }

  prod = {
    name = "terraform-prod-server"
    env  = "Production"
  }
}
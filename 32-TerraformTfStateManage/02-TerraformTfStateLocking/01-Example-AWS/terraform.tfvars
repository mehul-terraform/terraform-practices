aws_region    = "us-east-2"
ami_id        = "ami-03a112ae6a20795ec"
instance_type = "t2.micro"

instances = {
  terraform-tfstate-locking = {
    name = "terraform-tfstate-locking"
    env  = "Development"
  }
}
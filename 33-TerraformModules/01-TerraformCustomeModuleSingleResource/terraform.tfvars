aws_region = "us-east-2"

vpc_cidr = "10.0.0.0/16"
vpc_name = "terraform-vpc"

subnet_cidr       = "10.0.1.0/24"
subnet_name       = "terraform-public-subnet"
availability_zone = "us-east-2a"

sg_name       = "terraform-sg"
ami_id        = "ami-03a112ae6a20795ec"
instance_type = "t2.micro"
instance_name = "terraform-module-single-resource"
key_name      = "terraform-module-keypair"


# Provider
aws_region = "us-east-2"

# VPC Configuration
vpcs = {
  web-qa = {
    vpc_cidr = "10.0.0.0/16"
    vpc_name = "web-qa-vpc"
  }

  api-qa = {
    vpc_cidr = "10.1.0.0/16"
    vpc_name = "api-qa-vpc"
  }
}

# Subnet Configuration
subnets = {
  web-qa-public = {
    subnet_cidr       = "10.0.1.0/24"
    subnet_name       = "web-qa-public-subnet-1"
    availability_zone = "us-east-2a"
    vpc_key           = "web-qa"
  }

  api-qa-public = {
    subnet_cidr       = "10.1.1.0/24"
    subnet_name       = "api-qa-public-subnet-1"
    availability_zone = "us-east-2a"
    vpc_key           = "api-qa"
  }
}

# Internet Gateway Configuration
internet_gateways = {
  web-qa-igw = {
    name    = "web-qa-igw"
    vpc_key = "web-qa"
  }

  api-qa-igw = {
    name    = "api-qa-igw"
    vpc_key = "api-qa"
  }
}

# Route Table Configuration
route_tables = {
  web-qa-rt = {
    name    = "web-qa-main-rt"
    vpc_key = "web-qa"
    igw_key = "web-qa-igw"
  }

  api-qa-rt = {
    name    = "api-qa-main-rt"
    vpc_key = "api-qa"
    igw_key = "api-qa-igw"
  }
}

# Route Table Association Configuration
route_table_associations = {
  web-qa-association-1 = {
    subnet_key      = "web-qa-public"
    route_table_key = "web-qa-rt"
  }

  api-qa-association-1 = {
    subnet_key      = "api-qa-public"
    route_table_key = "api-qa-rt"
  }

}

# Security Group

security_groups = {
  web-qa = {
    sg_name     = "terraform-web-qa-sg"
    description = "Allow HTTP and HTTPS traffic"
    vpc_key     = "web-qa"

    ingress_rules = [
      {
        description = "Allow HTTP"
        from_port   = 80
        to_port     = 80
        protocol    = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
      },
      {
        description = "Allow HTTPS"
        from_port   = 443
        to_port     = 443
        protocol    = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
      }
    ]

    egress_rules = [
      {
        from_port   = 0
        to_port     = 0
        protocol    = "-1"
        cidr_blocks = ["0.0.0.0/0"]
      }
    ]
  }

  api-qa = {
    sg_name     = "terraform-api-qa-sg"
    description = "Allow SSH access"
    vpc_key     = "api-qa"

    ingress_rules = [
      {
        description = "Allow SSH"
        from_port   = 22
        to_port     = 22
        protocol    = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
      }
    ]

    egress_rules = [
      {
        from_port   = 0
        to_port     = 0
        protocol    = "-1"
        cidr_blocks = ["0.0.0.0/0"]
      }
    ]
  }
}

# KeyPair


key_pairs = {
  web-qa-key = {
    key_name = "terraform-web-qa-key-pair"
  }

  api-qa-key = {
    key_name = "terraform-api-qa-key-pair"
  }
}

# EC2 Instance

instances = {
  web-qa = {
    ami_id        = "ami-03a112ae6a20795ec"
    instance_type = "t3.micro"
    subnet_key    = "web-qa-public"
    sg_key        = "web-qa"
    key_pair_key  = "web-qa-key"
    instance_name = "terraform-web-qa-server"
  }

  api-qa = {
    ami_id        = "ami-03a112ae6a20795ec"
    instance_type = "t3.micro"
    subnet_key    = "api-qa-public"
    sg_key        = "api-qa"
    key_pair_key  = "api-qa-key"
    instance_name = "terraform-api-qa-server"
  }
}
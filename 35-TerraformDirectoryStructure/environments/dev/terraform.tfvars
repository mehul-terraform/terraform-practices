# Provider
aws_region = "us-east-2"

# VPC Configuration
vpcs = {
  web-dev = {
    vpc_cidr = "10.0.0.0/16"
    vpc_name = "web-dev-vpc"
  }

  api-dev = {
    vpc_cidr = "10.1.0.0/16"
    vpc_name = "api-dev-vpc"
  }
}

# Subnet Configuration
subnets = {
  web-dev-public = {
    subnet_cidr       = "10.0.1.0/24"
    subnet_name       = "web-dev-public-subnet-1"
    availability_zone = "us-east-2a"
    vpc_key           = "web-dev"
  }

  api-dev-public = {
    subnet_cidr       = "10.1.1.0/24"
    subnet_name       = "api-dev-public-subnet-1"
    availability_zone = "us-east-2a"
    vpc_key           = "api-dev"
  }
}

# Internet Gateway Configuration
internet_gateways = {
  web-dev-igw = {
    name    = "web-dev-igw"
    vpc_key = "web-dev"
  }

  api-dev-igw = {
    name    = "api-dev-igw"
    vpc_key = "api-dev"
  }
}

# Route Table Configuration
route_tables = {
  web-dev-rt = {
    name    = "web-dev-main-rt"
    vpc_key = "web-dev"
    igw_key = "web-dev-igw"
  }

  api-dev-rt = {
    name    = "api-dev-main-rt"
    vpc_key = "api-dev"
    igw_key = "api-dev-igw"
  }
}

# Route Table Association Configuration
route_table_associations = {
  web-dev-association-1 = {
    subnet_key      = "web-dev-public"
    route_table_key = "web-dev-rt"
  }

  api-dev-association-1 = {
    subnet_key      = "api-dev-public"
    route_table_key = "api-dev-rt"
  }

}

# Security Group

security_groups = {
  web-dev = {
    sg_name     = "terraform-web-dev-sg"
    description = "Allow HTTP and HTTPS traffic"
    vpc_key     = "web-dev"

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

  api-dev = {
    sg_name     = "terraform-api-dev-sg"
    description = "Allow SSH access"
    vpc_key     = "api-dev"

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
  web-dev-key = {
    key_name = "terraform-web-dev-key-pair"
  }

  api-dev-key = {
    key_name = "terraform-api-dev-key-pair"
  }
}

# EC2 Instance

instances = {
  web-dev = {
    ami_id        = "ami-03a112ae6a20795ec"
    instance_type = "t3.micro"
    subnet_key    = "web-dev-public"
    sg_key        = "web-dev"
    key_pair_key  = "web-dev-key"
    instance_name = "terraform-web-dev-dir-structure"
  }

  api-dev = {
    ami_id        = "ami-03a112ae6a20795ec"
    instance_type = "t3.micro"
    subnet_key    = "api-dev-public"
    sg_key        = "api-dev"
    key_pair_key  = "api-dev-key"
    instance_name = "terraform-api-dev-dir-structure"
  }
}
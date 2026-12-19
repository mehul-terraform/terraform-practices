# Provider
aws_region = "us-east-2"

# VPC Configuration
vpcs = {
  dev = {
    vpc_cidr = "10.0.0.0/16"
    vpc_name = "dev-vpc"
  }

  prod = {
    vpc_cidr = "10.1.0.0/16"
    vpc_name = "prod-vpc"
  }
}

# Subnet Configuration
subnets = {
  dev-public = {
    subnet_cidr       = "10.0.1.0/24"
    subnet_name       = "dev-public-subnet-1"
    availability_zone = "us-east-2a"
    vpc_key           = "dev"
  }

  prod-public = {
    subnet_cidr       = "10.1.1.0/24"
    subnet_name       = "prod-public-subnet-1"
    availability_zone = "us-east-2a"
    vpc_key           = "prod"
  }
}

# Internet Gateway Configuration
internet_gateways = {
  dev-igw = {
    name    = "dev-igw"
    vpc_key = "dev"
  }

  prod-igw = {
    name    = "prod-igw"
    vpc_key = "prod"
  }
}

# Route Table Configuration
route_tables = {
  dev-rt = {
    name    = "dev-main-rt"
    vpc_key = "dev"
    igw_key = "dev-igw"
  }

  prod-rt = {
    name    = "prod-main-rt"
    vpc_key = "prod"
    igw_key = "prod-igw"
  }
}

# Route Table Association Configuration
route_table_associations = {
  dev-association-1 = {
    subnet_key      = "dev-public"
    route_table_key = "dev-rt"
  }

  prod-association-1 = {
    subnet_key      = "prod-public"
    route_table_key = "prod-rt"
  }

}

# Security Group

security_groups = {
  web = {
    sg_name     = "terraform-web-sg"
    description = "Allow HTTP and HTTPS traffic"
    vpc_key     = "dev"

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

  prod = {
    sg_name     = "terraform-ssh-sg"
    description = "Allow SSH access"
    vpc_key     = "prod"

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
  dev-key = {
    key_name = "terraform-dev-key-pair"
  }

  prod-key = {
    key_name = "terraform-prod-key-pair"
  }
}

# EC2 Instance

instances = {
  dev = {
    ami_id        = "ami-03a112ae6a20795ec"
    instance_type = "t3.micro"
    subnet_key    = "dev-public"
    sg_key        = "web"
    key_pair_key  = "dev-key"
    instance_name = "terraform-dev-server"
  }

  prod = {
    ami_id        = "ami-03a112ae6a20795ec"
    instance_type = "t3.small"
    subnet_key    = "prod-public"
    sg_key        = "web"
    key_pair_key  = "prod-key"
    instance_name = "terraform-prod-server"
  }
}
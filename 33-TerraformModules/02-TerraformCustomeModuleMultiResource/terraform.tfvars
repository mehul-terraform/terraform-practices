# Provider
aws_region = "us-east-2"

# VPC Configuration
vpcs = {
  web = {
    vpc_cidr = "10.0.0.0/16"
    vpc_name = "web-vpc"
  }

  api = {
    vpc_cidr = "10.1.0.0/16"
    vpc_name = "api-vpc"
  }
}

# Subnet Configuration
subnets = {
  web-public = {
    subnet_cidr       = "10.0.1.0/24"
    subnet_name       = "web-public-subnet-1"
    availability_zone = "us-east-2a"
    vpc_key           = "web"
  }

  api-public = {
    subnet_cidr       = "10.1.1.0/24"
    subnet_name       = "api-public-subnet-1"
    availability_zone = "us-east-2a"
    vpc_key           = "api"
  }
}

# Internet Gateway Configuration
internet_gateways = {
  web-igw = {
    name    = "web-igw"
    vpc_key = "web"
  }

  api-igw = {
    name    = "api-igw"
    vpc_key = "api"
  }
}

# Route Table Configuration
route_tables = {
  web-rt = {
    name    = "web-main-rt"
    vpc_key = "web"
    igw_key = "web-igw"
  }

  api-rt = {
    name    = "api-main-rt"
    vpc_key = "api"
    igw_key = "api-igw"
  }
}

# Route Table Association Configuration
route_table_associations = {
  web-association-1 = {
    subnet_key      = "web-public"
    route_table_key = "web-rt"
  }

  api-association-1 = {
    subnet_key      = "api-public"
    route_table_key = "api-rt"
  }

}

# Security Group

security_groups = {
  web = {
    sg_name     = "terraform-web-sg"
    description = "Allow HTTP and HTTPS traffic"
    vpc_key     = "web"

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

  api = {
    sg_name     = "terraform-api-sg"
    description = "Allow SSH access"
    vpc_key     = "api"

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
  web-key = {
    key_name = "terraform-web-key-pair"
  }

  api-key = {
    key_name = "terraform-api-key-pair"
  }
}

# EC2 Instance

instances = {
  web = {
    ami_id        = "ami-03a112ae6a20795ec"
    instance_type = "t3.micro"
    subnet_key    = "web-public"
    sg_key        = "web"
    key_pair_key  = "web-key"
    instance_name = "terraform-web-multi-resource"
  }

  api = {
    ami_id        = "ami-03a112ae6a20795ec"
    instance_type = "t3.micro"
    subnet_key    = "api-public"
    sg_key        = "web"
    key_pair_key  = "api-key"
    instance_name = "terraform-api-multi-resource"
  }
}
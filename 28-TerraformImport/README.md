terraform import aws_vpc.main vpc_id

terraform import aws_security_group.main security_group_id

terraform state rm aws_vpc.main

terraform state rm aws_security_group.main
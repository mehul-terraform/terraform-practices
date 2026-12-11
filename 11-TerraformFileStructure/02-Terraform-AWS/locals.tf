locals {

  # Resource naming
  vpc_name = "${var.project_name}-${var.environment}-vpc"

  subnet_name = "${var.project_name}-${var.environment}-public-subnet"

  igw_name = "${var.project_name}-${var.environment}-igw"

  route_table_name = "${var.project_name}-${var.environment}-public-rt"

  # Common tags
  common_tags = {
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = "Terraform"
  }

}
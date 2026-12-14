module "vpc" {
  source  = "terraform-aws-modules/vpc/aws"
  version = "6.9.0"

  # Nom du VPC
  name = "${var.project_name}-${var.environment}-vpc"

  # CIDR du VPC
  cidr = var.vpc_cidr

  # Zones de disponibilite
  azs = var.availability_zones

  # Sous-reseaux
  private_subnets = var.private_subnet_cidrs
  public_subnets  = var.public_subnet_cidrs

  # Internet Gateway
  create_igw = true

  igw_tags = {
    Name = "${var.project_name}-${var.environment}-igw"
  }

  # NAT Gateway
  enable_nat_gateway = true
  single_nat_gateway = var.single_nat_gateway

  # DNS
  enable_dns_hostnames = true
  enable_dns_support   = true

  # Tags
  tags = {
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = "Terraform"
  }

}
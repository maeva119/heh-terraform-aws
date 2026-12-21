module "vpc" {
  # checkov:skip=CKV_TF_2:Utilisation d'un hash de commit immuable (CKV_TF_1) au lieu d'un tag mutable
  # checkov:skip=CKV2_AWS_12:Default security group verrouille via manage_default_security_group = true
  source = "git::https://github.com/terraform-aws-modules/terraform-aws-vpc.git?ref=de96717ffa9ef9315ea14687055c0d53f85db5c6"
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

  # Verrouille le Default Security Group (corrige CKV2_AWS_12)
  manage_default_security_group  = true
  default_security_group_ingress = []
  default_security_group_egress  = []

  resource "aws_vpc" "intentional_ci_failure" {
    invalid_argument = true
  }
}
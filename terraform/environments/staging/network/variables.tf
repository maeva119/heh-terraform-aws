variable "aws_region" {
  description = "Region AWS de deploiement"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Nom du projet"
  type        = string
}

variable "environment" {
  description = "Environnement de deploiement"
  type        = string
}

variable "vpc_cidr" {
  description = "Plage CIDR du VPC"
  type        = string
}

variable "public_subnet_cidrs" {
  description = "Plages CIDR des sous-reseaux publics"
  type        = list(string)
}

variable "private_subnet_cidrs" {
  description = "Plages CIDR des sous-reseaux prives"
  type        = list(string)
}

variable "availability_zones" {
  description = "Zones de disponibilite AWS"
  type        = list(string)
}

variable "single_nat_gateway" {
  description = "Utiliser une seule NAT Gateway"
  type        = bool
}

variable "project_name" {
  description = "Nom du projet"
  type        = string
}

variable "environment" {
  description = "Environnement de deploiement"
  type        = string
}

variable "vpc_id" {
  description = "Identifiant du VPC"
  type        = string
}

variable "subnet_id" {
  description = "Identifiant du sous-reseau public"
  type        = string
}

variable "instance_type" {
  description = "Type de l'instance EC2"
  type        = string
}

variable "ami_id" {
  description = "Identifiant de l'AMI"
  type        = string
}

variable "associate_public_ip_address" {
  description = "Indique si l'instance EC2 reçoit une adresse IPv4 publique"
  type        = bool
}

variable "enable_public_load_balancer" {
  description = "Indique si l'application est exposée via un ALB public"
  type        = bool
}

variable "public_subnet_ids" {
  description = "Identifiants des sous-reseaux publics utilisés par l'ALB"
  type        = list(string)
}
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
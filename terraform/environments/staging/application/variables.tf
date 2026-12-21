variable "aws_region" {
  description = "Region AWS de deploiement"
  type        = string
}

variable "project_name" {
  description = "Nom du projet"
  type        = string
}

variable "environment" {
  description = "Environnement de deploiement"
  type        = string
}

variable "instance_type" {
  description = "Type de l'instance EC2"
  type        = string
}

variable "state_bucket" {
  description = "Bucket S3 contenant l'etat Terraform du reseau"
  type        = string
}

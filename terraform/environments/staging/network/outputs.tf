output "vpc_id" {
  description = "Identifiant du VPC"
  value       = module.vpc.vpc_id
}

output "public_subnet_ids" {
  description = "Identifiants des sous-reseaux publics"
  value       = module.vpc.public_subnets
}

output "private_subnet_ids" {
  description = "Identifiants des sous-reseaux prives"
  value       = module.vpc.private_subnets
}

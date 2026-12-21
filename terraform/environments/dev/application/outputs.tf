output "public_dns" {
  description = "DNS public du serveur Nginx"
  value       = module.application.public_dns
}

output "public_ip" {
  description = "Adresse IP publique du serveur"
  value       = module.application.public_ip
}

output "instance_id" {
  description = "Identifiant EC2"
  value       = module.application.instance_id
}

output "application_url" {
  description = "URL HTTP publique de l'application"
  value       = module.application.application_url
}

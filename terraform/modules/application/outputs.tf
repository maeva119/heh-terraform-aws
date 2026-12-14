output "instance_id" {
  description = "Identifiant de l'instance EC2"
  value       = aws_instance.app_instance.id
}

output "public_dns" {
  description = "DNS public de l'instance EC2"
  value       = aws_instance.app_instance.public_dns
}

output "public_ip" {
  description = "Adresse IP publique de l'instance"
  value       = aws_instance.app_instance.public_ip
}
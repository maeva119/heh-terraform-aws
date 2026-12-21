output "instance_id" {
  description = "Identifiant de l'instance EC2"
  value       = aws_instance.app_instance.id
}

output "public_dns" {
  description = "DNS public de l'application"
  value = var.enable_public_load_balancer ? (
    aws_lb.application[0].dns_name
  ) : aws_instance.app_instance.public_dns
}

output "public_ip" {
  description = "Adresse IP publique de l'instance"
  value       = aws_instance.app_instance.public_ip
}

output "application_url" {
  description = "URL HTTP publique de l'application"
  value = var.enable_public_load_balancer ? (
    "http://${aws_lb.application[0].dns_name}"
  ) : "http://${aws_instance.app_instance.public_dns}"
}
resource "aws_security_group" "app_sg" {
  name        = "${var.project_name}-${var.environment}-app-sg"
  description = "Security group for application servers"
  vpc_id      = var.vpc_id

  #checkov:skip=CKV_AWS_260:Public HTTP access required for the educational Nginx application
  ingress {
    description = "Allow HTTP access to Nginx"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    description = "Allow HTTP for package repositories"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    description = "Allow outbound HTTPS"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_instance" "app_instance" {
  #checkov:skip=CKV_AWS_88:Public IP required for educational Nginx deployment
  #checkov:skip=CKV2_AWS_41:No AWS API access required by this Nginx instance
  ami                         = var.ami_id
  instance_type               = var.instance_type
  subnet_id                   = var.subnet_id
  vpc_security_group_ids      = [aws_security_group.app_sg.id]
  associate_public_ip_address = true
  user_data_replace_on_change = true

  tags = {
    Name        = "${var.project_name}-${var.environment}-app-instance"
    Project     = var.project_name
    Environment = var.environment
  }

  user_data = templatefile(
    "${path.module}/templates/user_data.sh.tpl",
    {
      project_name = var.project_name
      environment  = var.environment
    }
  )

  metadata_options {
    http_tokens = "required"
  }

  root_block_device {
    encrypted = true
  }

  monitoring    = true
  ebs_optimized = true
}
resource "aws_security_group" "app_sg" {
  name        = "${var.project_name}-${var.environment}-app-sg"
  description = "Security group for application servers"
  vpc_id      = var.vpc_id

  #checkov:skip=CKV_AWS_260:DEV remains directly public; STAGING accepts HTTP only from its public ALB.
  ingress {
    description = "Allow HTTP access to Nginx"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = var.enable_public_load_balancer ? [] : ["0.0.0.0/0"]
    security_groups = var.enable_public_load_balancer ? [
      aws_security_group.app_alb[0].id
    ] : []
  }

  #checkov:skip=CKV_AWS_382:Unrestricted egress is required by the project architecture
  egress {
    description = "Allow all outbound traffic as required by the project architecture"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_instance" "app_instance" {
  #checkov:skip=CKV_AWS_88:DEV remains directly public; STAGING disables the EC2 public IP and uses an ALB.
  #checkov:skip=CKV2_AWS_41:No AWS API access required by this Nginx instance
  ami                         = var.ami_id
  instance_type               = var.instance_type
  subnet_id                   = var.subnet_id
  vpc_security_group_ids      = [aws_security_group.app_sg.id]
  associate_public_ip_address = var.associate_public_ip_address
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

resource "aws_security_group" "app_alb" {
  count = var.enable_public_load_balancer ? 1 : 0

  name        = "${var.project_name}-${var.environment}-app-alb-sg"
  description = "Allow public HTTP to the application load balancer"
  vpc_id      = var.vpc_id

  #checkov:skip=CKV_AWS_260:Public HTTP is intentionally served through the ALB; the EC2 instance remains private.
  ingress {
    description = "Allow public HTTP to the application"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    description = "Allow HTTP traffic to application targets"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_lb" "application" {
  count = var.enable_public_load_balancer ? 1 : 0

  #checkov:skip=CKV_AWS_91:STAGING is an educational environment without an access-log archive.
  #checkov:skip=CKV_AWS_150:STAGING resources must remain destroyable in the training lab.
  #checkov:skip=CKV2_AWS_28:WAF is outside this educational environment's approved cost scope.
  name                       = "${var.project_name}-${var.environment}-app-alb"
  internal                   = false
  load_balancer_type         = "application"
  security_groups            = [aws_security_group.app_alb[0].id]
  subnets                    = var.public_subnet_ids
  drop_invalid_header_fields = true
}

resource "aws_lb_target_group" "application" {
  count = var.enable_public_load_balancer ? 1 : 0

  name        = "${var.project_name}-${var.environment}-app-tg"
  port        = 80
  protocol    = "HTTP"
  target_type = "instance"
  vpc_id      = var.vpc_id

  health_check {
    path    = "/"
    matcher = "200-399"
  }
}

resource "aws_lb_target_group_attachment" "application" {
  count = var.enable_public_load_balancer ? 1 : 0

  target_group_arn = aws_lb_target_group.application[0].arn
  target_id        = aws_instance.app_instance.id
  port             = 80
}

resource "aws_lb_listener" "application" {
  count = var.enable_public_load_balancer ? 1 : 0

  #checkov:skip=CKV_AWS_2:No TLS certificate or domain is configured for this educational HTTP-only application.
  #checkov:skip=CKV2_AWS_20:No publicly valid TLS domain/certificate is available for this educational STAGING environment.
  #checkov:skip=CKV_AWS_378:HTTP is retained for the educational application under an accepted policy exception.
  #checkov:skip=CKV_AWS_103:No HTTPS listener or TLS policy is configured without a public certificate.
  load_balancer_arn = aws_lb.application[0].arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.application[0].arn
  }
}
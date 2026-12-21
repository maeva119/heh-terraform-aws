provider "aws" {
  region = var.aws_region
}

data "terraform_remote_state" "network" {
  backend = "s3"

  config = {
    bucket = var.state_bucket
    key    = "network/terraform.tfstate"
    region = "us-east-1"
  }
}

module "application" {
  source = "../../../modules/application"

  project_name  = var.project_name
  environment   = var.environment
  instance_type = var.instance_type

  vpc_id = data.terraform_remote_state.network.outputs.vpc_id

  subnet_id         = data.terraform_remote_state.network.outputs.public_subnet_ids[0]
  public_subnet_ids = data.terraform_remote_state.network.outputs.public_subnet_ids

  associate_public_ip_address = true
  enable_public_load_balancer = false

  ami_id = data.aws_ami.amazon_linux.id
}

data "aws_ami" "amazon_linux" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-2023.*-x86_64"]
  }

  filter {
    name   = "architecture"
    values = ["x86_64"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

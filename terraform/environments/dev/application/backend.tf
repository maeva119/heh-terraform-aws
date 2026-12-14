terraform {
  backend "s3" {
    bucket  = "heh-ange-chedjou-tfstate-dev-2026"
    key     = "application/terraform.tfstate"
    region  = "us-east-1"
    encrypt = true
  }
}

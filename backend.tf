terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  backend "s3" {
    bucket = "lab5-terraform-state-6424a2"
    key    = "lab5/terraform.tfstate"
    region = "eu-north-1"
  }
}

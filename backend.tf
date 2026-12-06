terraform {
  required_version = ">= 1.10.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  # use_lockfile needs terraform >= 1.10
  backend "s3" {
    bucket       = "lab5-terraform-state-6424a2"
    key          = "lab5/terraform.tfstate"
    region       = "eu-north-1"
    encrypt      = true
    use_lockfile = true
  }
}

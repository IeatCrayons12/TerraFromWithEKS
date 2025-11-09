terraform {
  required_version = ">= 1.6.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  backend "s3" {
    bucket = "my-eks-terraform-state"
    key    = "eks/terraform.tfstate"
    region = "ap-southeast-1"
  }
}
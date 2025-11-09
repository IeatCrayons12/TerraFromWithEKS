terraform {
  required_version = ">= 1.6.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 5.25.0"
    }
  }

  backend "s3" {
    bucket = "khamushu-eks-terraform-state"
    key    = "env/dev/terraform.tfstate"
    region = "ap-southeast-1"
  }
}

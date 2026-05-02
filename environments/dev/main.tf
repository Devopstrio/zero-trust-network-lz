terraform {
  required_version = ">= 1.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

module "zt_foundation" {
  source = "../../modules/networking"

  vpc_cidr    = "10.80.0.0/16"
  environment = "dev"
}

module "zt_microsegment" {
  source = "../../modules/segmentation"

  vpc_id = module.zt_foundation.vpc_id
}

resource "aws_iam_role" "zt_workload" {
  name = "zt-workload-role-dev"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "ec2.amazonaws.com"
        }
      },
    ]
  })
}

output "vpc_id" {
  value = module.zt_foundation.vpc_id
}

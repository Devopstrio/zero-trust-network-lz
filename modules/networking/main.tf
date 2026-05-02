variable "vpc_cidr" {
  type = string
}

variable "environment" {
  type = string
}

resource "aws_vpc" "zt_vpc" {
  cidr_block           = var.vpc_cidr
  enable_dns_hostnames = true

  tags = {
    Name        = "zt-vpc-${var.environment}"
    Environment = var.environment
    Policy      = "Zero-Trust"
  }
}

resource "aws_subnet" "isolated" {
  vpc_id     = aws_vpc.zt_vpc.id
  cidr_block = cidrsubnet(var.vpc_cidr, 8, 1)

  tags = {
    Name = "subnet-isolated-${var.environment}"
  }
}

output "vpc_id" {
  value = aws_vpc.zt_vpc.id
}

output "subnet_id" {
  value = aws_subnet.isolated.id
}

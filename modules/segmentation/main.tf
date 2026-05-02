variable "vpc_id" {
  type = string
}

resource "aws_security_group" "microsegment" {
  name        = "sg-zero-trust-microsegment"
  description = "Micro-segmentation group for service isolation"
  vpc_id      = var.vpc_id

  # Allow only identity-verified traffic
  ingress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    self        = true
    description = "Service-to-service verified link"
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

output "sg_id" {
  value = aws_security_group.microsegment.id
}

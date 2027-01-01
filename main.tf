resource "aws_security_group" "private_server" {
  name        = "private-server"
  description = "SSH from inside the VPC only"

  ingress {
    description = "SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["172.31.0.0/16"]
  }
}

resource "aws_security_group" "test" {
  name        = "Test-SG"
  description = "This is temporary security group"
  vpc_id      = data.aws_vpc.existing.id

  tags = {
    Name = "Test-SG"
  }
}

resource "aws_vpc_security_group_ingress_rule" "allow443" {
  security_group_id = aws_security_group.test.id
  cidr_ipv4         = data.aws_vpc.existing.cidr_block
  from_port         = 443
  ip_protocol       = "tcp"
  to_port           = 443
}
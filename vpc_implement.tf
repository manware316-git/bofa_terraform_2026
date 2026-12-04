# calling existing vpc using vpc id 

data "aws_vpc" "existing" {
  id = var.vpc_info
}

# creating subnet using above vpc 
# creating subnet using above vpc 
resource "aws_subnet" "main" {
  vpc_id     = data.aws_vpc.existing.id # calling vpc exsiting
  cidr_block = var.vpc_subnet_range # will replace it
  map_public_ip_on_launch = var.vpc_public_ip

  tags = {
    Name = var.vpc_subnet_name
  }
}

# creating security group 
resource "aws_security_group" "allow_tls" {
  name        = "${var.vpc_subnet_name}-security-group"
  description = "Allow TLS inbound traffic and all outbound traffic"
  vpc_id      = data.aws_vpc.existing.id

  tags = {
    Name = "${var.vpc_subnet_name}-security-group"
  }
}
# rule to allow 80 port
resource "aws_vpc_security_group_ingress_rule" "allow_tls_ipv4" {
  security_group_id = aws_security_group.allow_tls.id
  cidr_ipv4         = "0.0.0.0/0" # allow from everywhere
  from_port         = 80
  ip_protocol       = "tcp"
  to_port           = 80
  description = "allow 80 port traffic"
}
# rule to allow 8080 port
resource "aws_vpc_security_group_ingress_rule" "allow_port_8080" {
  security_group_id = aws_security_group.allow_tls.id
  cidr_ipv4         = "0.0.0.0/0" # allow from everywhere
  from_port         = 8080
  ip_protocol       = "tcp"
  to_port           = 8080
  description = "allow 8080 port traffic"
}
# rule to allow 22 port
resource "aws_vpc_security_group_ingress_rule" "allow_port_22" {
  security_group_id = aws_security_group.allow_tls.id
  cidr_ipv4         = "0.0.0.0/0" # allow from everywhere
  from_port         = 22
  ip_protocol       = "tcp"
  to_port           = 22
  description = "allow 22 port traffic"
}
resource "aws_vpc_security_group_egress_rule" "allow_all_traffic_ipv4" {
  security_group_id = aws_security_group.allow_tls.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1" # semantically equivalent to all ports
}
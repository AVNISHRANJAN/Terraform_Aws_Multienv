resource "aws_key_pair" "my_key_pair" {
  key_name   = "${var.env}-${var.instance_name}-key"
  public_key = file(var.public_key_path)

  tags = merge(var.tags, {
    Name = "${var.env}-${var.instance_name}-key"
  })
}

data "aws_vpc" "default" {
  default = true
}

resource "aws_security_group" "my_security_group" {
  name        = "${var.env}-${var.instance_name}-sg"
  description = "Security group for ${var.env} EC2 instances"
  vpc_id      = data.aws_vpc.default.id

  tags = merge(var.tags, {
    Name = "${var.env}-${var.instance_name}-sg"
  })
}

resource "aws_vpc_security_group_ingress_rule" "allow_http" {
  security_group_id = aws_security_group.my_security_group.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 80
  ip_protocol       = "tcp"
  to_port           = 80
}

resource "aws_vpc_security_group_ingress_rule" "allow_ssh" {
  for_each = toset(var.allowed_ssh_cidr_blocks)

  security_group_id = aws_security_group.my_security_group.id
  cidr_ipv4         = each.value
  from_port         = 22
  ip_protocol       = "tcp"
  to_port           = 22
}


resource "aws_vpc_security_group_egress_rule" "allow_all_traffic" {
  security_group_id = aws_security_group.my_security_group.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}

resource "aws_instance" "my_instance" {
  count = var.instance_count

  ami                    = var.ami_id
  instance_type          = var.instance_type
  key_name               = aws_key_pair.my_key_pair.key_name
  vpc_security_group_ids = [aws_security_group.my_security_group.id]

  root_block_device {
    volume_size = var.root_volume_size
    volume_type = "gp3"
  }

  tags = merge(var.tags, {
    Name = "${var.env}-${var.instance_name}-${count.index + 1}"
  })
}

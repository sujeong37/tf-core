resource "aws_security_group" "instance_app" {
  name   = "${local.namespace}-sg-instance-${local.instance.name}"
  vpc_id = local.vpc_id

  ingress {
    from_port       = local.instance.allow_access.port
    to_port         = local.instance.allow_access.port
    protocol        = "tcp"
    security_groups = local.instance.allow_access.security_group_ids
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${local.namespace}-sg-instance-${local.instance.name}"
  }
}

resource "aws_instance" "this" {
  ami                         = local.instance.ami
  instance_type               = local.instance.instance_type
  associate_public_ip_address = local.instance.associate_public_ip_address
  subnet_id                   = local.instance.subnet_id

  vpc_security_group_ids = [aws_security_group.instance_app.id]
  iam_instance_profile   = aws_iam_instance_profile.this.name

  tags = {
    Name = "${local.namespace}-instance-${local.instance.name}"
  }
}

resource "aws_lb_target_group_attachment" "this" {
  target_group_arn = local.lb.target_group_arn
  target_id        = aws_instance.this.id
  port             = local.instance.allow_access.port
}
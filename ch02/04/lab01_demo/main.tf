resource "aws_iam_role" "instance" {
  name = "${local.namespace}-iamrole-instance"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Action = "sts:AssumeRole"
      Principal = {
        Service = ["ec2.amazonaws.com"]
      }
    }]
  })

  tags = {
    Name = "${local.namespace}-iamrole-instance"
  }
}

resource "aws_iam_role_policy_attachment" "instance" {
  role       = aws_iam_role.instance.name      # 참조를 써야 role을 먼저 만들고 그 다음에 attachment를 만든다. 그런데 문자열로 직접 쓰면 
                                               # 그냥 글자일 뿐이라 두 리소스 사이에 관계가 없다고 판단하여 두 리소스를 동시에 만들어서 오류가 날 수 있다.
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore" # IAM -> 정책 -> AmazonSSMManagedInstanceCore의 arn
}

resource "aws_iam_instance_profile" "instance" {
  name = "${local.namespace}-iamprofile-instance"
  role = aws_iam_role.instance.name

  tags = {
    Name = "${local.namespace}-iamprofile-instance"
  }
}

resource "aws_security_group" "instance" {
  name = "${local.namespace}-sg-instance"

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1" # 모든 프로토콜 허용한다는 뜻
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    name = "${local.namespace}-sg-instance"
  }
}

resource "aws_instance" "ssm_test" {
  ami                    = "ami-0c003e98ceffee43e"
  instance_type          = "t3.small"
  vpc_security_group_ids = [aws_security_group.instance.id]
  iam_instance_profile   = aws_iam_instance_profile.instance.name

  depends_on = [aws_iam_role_policy_attachment.instance]

  tags = {
    Name = "${local.namespace}-instance-ssm-test"
  }
}
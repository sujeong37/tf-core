locals {
  org     = "tf-core"
  project = "lab03"

  namespace = "${local.org}-${local.project}"

  iamrole = {
    name = "instance"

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

    policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"     # IAM -> 정책 -> AmazonSSMManagedInstanceCore의 arn
  }

  instance = {
    name = "ssm_test"

    ami = "ami-0c003e98ceffee43e"
    instance_type = "t3.small"
    associate_public_ip_address = true

    allow_access = {
        port = 80
        cidr_blocks = ["0.0.0.0/0"]
    }
  }
}
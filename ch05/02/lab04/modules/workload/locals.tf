locals {
  namespace = var.namespace

  vpc_id = var.vpc_id

  iamrole = {
    name = "instance"

    assume_role_policy = data.aws_iam_policy_document.ec2_assume_role.json
    policy_arn         = data.aws_iam_policy.ssm_instance_core.arn
  }

  instance = {
    name = "app"

    ami                         = data.aws_ami.amazon_linux.id
    instance_type               = "t3.small"
    associate_public_ip_address = false
    subnet_id                   = var.instance_subnet_id

    allow_access = {
      port               = 80
      security_group_ids = var.instance_allow_access_security_group_ids
    }
  }

  lb = {
    target_group_arn = var.lb_target_group_arn
  }
}
locals {
  namespace = var.namespace

  vpc_id = var.vpc_id

  iamrole = {
    name = "instance"

    assume_role_policy = data.aws_iam_policy_document.ec2_assume_role.json
    policy_arns        = concat([data.aws_iam_policy.ssm_instance_core.arn], var.iamrole_policy_arns)
  }

  asg = {
    name = "app"

    min_size         = 1
    max_size         = 2
    desired_capacity = 1

    vpc_zone_identifier = var.asg_vpc_zone_identifier
    target_group_arns   = var.asg_target_group_arns

    health_check_type         = "ELB"
    health_check_grace_period = 400

    instance_refresh = {
      strategy = "Rolling"

      preferences = {
        min_healthy_percentage = 100
        max_healthy_percentage = 200
        instance_warmup        = 60
      }
    }

    deploy_version = var.asg_deploy_version

  }

  lt = {
    name = "app"

    image_id      = data.aws_ami.amazon_linux.id
    instance_type = "t3.small"

    user_data = base64encode(templatefile("${path.module}/templates/user_data.sh.tpl", {
      profile     = "dev"
      server_port = 8080
      db_host     = var.lt_user_data_db_host
      db_port     = var.lt_user_data_db_port
      db_name     = var.lt_user_data_db_name
      db_username = var.lt_user_data_db_username
      db_password = var.lt_user_data_db_password
      s3_bucket   = var.lt_user_data_s3_bucket
    }))

    allow_access = {
      port               = 8080
      security_group_ids = var.lt_allow_access_security_group_ids
    }
  }
}
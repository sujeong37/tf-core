resource "aws_iam_role" "instance" {
    name ="${local.namespace}-iamrole-${local.iamrole.name}"

    assume_role_policy =  local.iamrole.assume_role_policy

    tags = {
        Name = "${local.namespace}-iamrole-instance"
    }
}

resource "aws_iam_role_policy_attachment" "instance" {
    role = aws_iam_role.instance.name
    policy_arn = local.iamrole.policy_arn     # IAM -> 정책 -> AmazonSSMManagedInstanceCore의 arn
}

resource "aws_iam_instance_profile" "instance" {
    name = "${local.namespace}-iamprofile-${local.iamrole.name}"
    role = aws_iam_role.instance.name

    tags = {
        Name = "${local.namespace}-iamprofile-${local.iamrole.name}"
    }
}

resource "aws_security_group" "instance" {
    name = "${local.namespace}-sg-${local.instance.name}"

    ingress {
        from_port   = local.instance.allow_access.port
        to_port     = local.instance.allow_access.port
        protocol    = "tcp"     
        cidr_blocks = local.instance.allow_access.port
    }

    egress {
        from_port = 0
        to_port = 0
        protocol = "-1"     # 모든 프로토콜 허용한다는 뜻
        cidr_blocks = ["0.0.0.0/0"]
    }

    tags = {
        name = "${local.namespace}-sg-instance"
    }
}

resource "aws_instance" "ssm_test" {
    ami = local.instance.ami
    instance_type = local.instance.instance_type
    associate_public_ip_address = local.instance.associate_public_ip_address

    vpc_security_group_ids = [aws_security_group.instance.id]
    iam_instance_profile = aws_iam_instance_profile.instance.name

    depends_on = [aws_iam_role_policy_attachment.instance]

    tags = {
        Name = "${local.namespace}-instance-${local.instance.name}"
    }
}
resource "aws_iam_role" "this" {
  name = "${local.namespace}-iamrole-${local.iamrole.name}"

  assume_role_policy = local.iamrole.assume_role_policy

  tags = {
    Name = "${local.namespace}-iamrole-${local.iamrole.name}"
  }
}

resource "aws_iam_role_policy_attachment" "this" {
  count = length(local.iamrole.policy_arns)

  role       = aws_iam_role.this.name
  policy_arn = local.iamrole.policy_arns[count.index]
}

# polivy_arns의 길이가 이 코드에서는 2이다.
# resource "aws_iam_role_policy_attachment" "this" {
#   count = 2

# count = 2가 count.index에 들어가서 [0]과 [1]이 된다.
#   role       = aws_iam_role.this.name
#   policy_arn = local.iamrole.policy_arns[count.index]
# }

# resource "aws_iam_role_policy_attachment" "this" {
#   role       = aws_iam_role.this.name
#   policy_arn = local.iamrole.policy_arns[0]
# }

# resource "aws_iam_role_policy_attachment" "this" {
#   role       = aws_iam_role.this.name
#   policy_arn = local.iamrole.policy_arns[1]
# }

resource "aws_iam_instance_profile" "this" {
  name = "${local.namespace}-iamprofile-${local.iamrole.name}"
  role = aws_iam_role.this.name

  tags = {
    Name = "${local.namespace}-iamprofile-${local.iamrole.name}"
  }
}

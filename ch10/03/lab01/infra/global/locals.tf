locals {
  org       = "tf-core"
  project   = "oidc-github"
  namespace = "${local.org}-${local.project}"

  github = {
    owner    = "sujeong37"
    owner_id = "171641760"
  }

  iamoidcp = {
    name            = "github-workflow"

    url             = "https://token.actions.githubusercontent.com"
    client_id_list  = ["sts.amazonaws.com"]
    thumbprint_list = ["ffffffffffffffffffffffffffffffffffffffff"]
  }

  iamrole = {
    name = "github-workflow"

    assume_role_policy = {
      Statement = {
        Condition = {
          aud = "sts.amazonaws.com"
          sub = [
            "repo:${local.github.owner}/*:*",                         # 이름 형식 (2026-07-15 이전 저장소)
            "repo:${local.github.owner}@${local.github.owner_id}/*:*" # 불변 형식 (이후 저장소)
          ]
        }
      }
    }

    policy_arn = data.aws_iam_policy.admin_access.arn
  }
}
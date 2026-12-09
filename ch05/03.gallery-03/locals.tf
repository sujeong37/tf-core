locals {
  org     = "tf-core"
  project = "gallery"

  namespace = "${local.org}-${local.project}"

  infra = {
    db = {
      password = var.infra_db_password
    }
    asg = {
      deploy_version = "1.0.0"
    }
  }
}

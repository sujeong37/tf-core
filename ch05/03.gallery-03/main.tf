# module "workload" {
#   source    = "./modules/workload"
#   namespace = local.namespace

#   vpc_id = module.network.vpc.id

#   asg_vpc_zone_identifier = [module.network.subnet["private-a"].id, module.network.subnet["private-b"].id]
#   asg_target_group_arns   = [module.platform.lb.target_group_arn]
#   asg_deploy_version      = local.infra.asg.deploy_version

#   lt_user_data_db_host     = module.platform.db.address
#   lt_user_data_db_port     = module.platform.db.port
#   lt_user_data_db_name     = module.platform.db.db_name
#   lt_user_data_db_username = module.platform.db.username
#   lt_user_data_db_password = local.infra.db.password

#   lt_user_data_s3_bucket = module.platform.s3bucket.bucket

#   lt_allow_access_security_group_ids = [module.platform.lb.security_group_id]

#   iamrole_policy_arns = [module.platform.s3bucket.policy_arn]
# }

# module "platform" {
#   source    = "./modules/platform"
#   namespace = local.namespace

#   vpc_id     = module.network.vpc.id
#   lb_subnets = [module.network.subnet["public-a"].id, module.network.subnet["public-b"].id]

#   db_subnet_ids               = [module.network.subnet["private-c"].id, module.network.subnet["private-d"].id]
#   db_allow_access_cidr_blocks = [module.network.subnet["private-a"].cidr_block, module.network.subnet["private-b"].cidr_block]
#   db_password                 = local.infra.db.password
# }

module "network" {
  source    = "./modules/network"
  namespace = local.namespace
}


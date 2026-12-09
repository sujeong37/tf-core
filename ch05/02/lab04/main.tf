module "workload" {
  source    = "./modules/workload"
  namespace = local.namespace

  vpc_id = module.network.vpc.id

  instance_subnet_id                       = module.network.subnet["private-a"].id
  instance_allow_access_security_group_ids = [module.platform.lb.security_group_id]

  lb_target_group_arn = module.platform.lb.target_group_arn
}

module "platform" {
  source    = "./modules/platform"
  namespace = local.namespace

  vpc_id     = module.network.vpc.id
  lb_subnets = [module.network.subnet["public-a"].id, module.network.subnet["public-b"].id]
}

module "network" {
  source    = "./modules/network"
  namespace = local.namespace
}


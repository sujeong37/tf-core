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
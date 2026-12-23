module "network" {
  source = "git::https://github.com/meridian-platform-sp/meridian-terraform-modules.git//modules/network?ref=v1.0.0"

  name       = "meridian-dev"
  cidr_block = "10.10.0.0/16"
  az_count   = 2
}

module "app" {
  source = "git::https://github.com/meridian-platform-sp/meridian-terraform-modules.git//modules/app?ref=v1.1.0"
  count  = var.app_enabled ? 1 : 0

  name               = "meridian-dev"
  vpc_id             = module.network.vpc_id
  public_subnet_ids  = module.network.public_subnet_ids
  private_subnet_ids = module.network.private_subnet_ids
}

module "database" {
  source = "git::https://github.com/meridian-platform-sp/meridian-terraform-modules.git//modules/database?ref=v1.2.0"
  count  = var.database_enabled ? 1 : 0

  name                    = "meridian-dev"
  vpc_id                  = module.network.vpc_id
  private_subnet_ids      = module.network.private_subnet_ids
  allowed_security_groups = { for app in module.app : "app" => app.app_security_group_id }
  protected               = false # dev data is throwaway
}

module "network" {
  source = "git::https://github.com/meridian-platform-sp/meridian-terraform-modules.git//modules/network?ref=v1.0.0"

  name       = "meridian-dev"
  cidr_block = "10.10.0.0/16"
  az_count   = 2
}

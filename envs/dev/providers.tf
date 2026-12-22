provider "aws" {
  region = "us-east-1"

  default_tags {
    tags = {
      Project    = "meridian"
      Env        = "dev"
      Owner      = "platform"
      CostCenter = "platform"
      ManagedBy  = "terraform"
      Repo       = "meridian-infra-live/envs/dev"
    }
  }
}

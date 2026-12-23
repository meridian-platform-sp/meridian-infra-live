output "vpc_id" {
  value = module.network.vpc_id
}

output "public_subnet_ids" {
  value = module.network.public_subnet_ids
}

output "private_subnet_ids" {
  value = module.network.private_subnet_ids
}

output "app_url" {
  value = one(module.app[*].url)
}

output "database_address" {
  value = one(module.database[*].address)
}

output "database_secret_arn" {
  value = one(module.database[*].secret_arn)
}

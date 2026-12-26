output "dev_vpc_id" {
    value = module.vpc_dev.vpc_id
}

output "prod_public_subnet_ids" {
    value = module.vpc_prod.public_subnet_ids
}
module "vpc_dev" {
    source = "./modules/vpc"
    name   = "dev"
    vpc_cidr = "10.20.0.0/16"

} 

module "vpc_prod" {
    source = "./modules/vpc"
    name   = "prod"
    vpc_cidr = "10.30.0.0/16"
}


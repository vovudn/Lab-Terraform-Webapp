module "networking" {
  source = "./modules/networking"

  project_name         = var.project_name
  vpc_cidr             = var.vpc_cidr
  public_subnet_cidr   = var.public_subnet_cidr
  private_subnet_cidr  = var.private_subnet_cidr
  private_subnet_cidr_2 = var.private_subnet_cidr_2
}

module "security" {
  source = "./modules/security"

  project_name = var.project_name
  vpc_id       = module.networking.vpc_id
}

module "compute" {
  source = "./modules/compute"

  project_name      = var.project_name
  instance_type     = var.instance_type
  subnet_id         = module.networking.public_subnet_id
  security_group_id = module.security.ec2_security_group_id
}

module "database" {
  source = "./modules/database"

  project_name      = var.project_name
  subnet_ids        = module.networking.private_subnet_ids
  security_group_id = module.security.rds_security_group_id
  db_username       = var.db_username
  db_password       = var.db_password
  db_name           = var.db_name
}

module "storage" {
  source = "./modules/storage"

  project_name = var.project_name
}

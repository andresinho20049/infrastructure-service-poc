// This file orchestrates the Terraform modules for AWS infrastructure.

module "main_vpc" {
  source = "./modules/vpc"

  vpc_name       = var.vpc_name
  vpc_cidr_block = var.vpc_cidr_block

  public_subnet_cidrs  = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs
  public_azs           = var.public_azs
  private_azs          = var.private_azs

  account_username = var.account_username
  region           = var.region
  environment      = var.environment
  project          = var.project
}

module "rds" {
  source = "./modules/rds"

  # --- VPC Module Outputs (Inputs to this module) ---
  vpc_id             = module.main_vpc.vpc_id
  private_sg_id      = module.main_vpc.private_security_group_id
  public_sg_id       = module.main_vpc.public_security_group_id
  private_subnet_ids = module.main_vpc.private_subnet_ids
  public_subnet_ids  = module.main_vpc.public_subnet_ids

  cluster_identifier = var.cluster_identifier
  engine             = var.engine
  engine_version     = var.engine_version
  engine_mode        = var.engine_mode

  # --- RDS Specific Variables ---
  db_name     = var.db_name
  db_username = var.db_username
  db_password = var.db_password

  create_bastion = var.create_bastion

  account_username = var.account_username
  region           = var.region
  environment      = var.environment
  project          = var.project

  depends_on = [module.main_vpc]
}

module "ecs" {
  source = "./modules/ecs"

  # --- VPC Module Outputs ---
  vpc_id             = module.main_vpc.vpc_id
  public_subnet_ids  = module.main_vpc.public_subnet_ids
  private_subnet_ids = module.main_vpc.private_subnet_ids
  public_sg_id       = module.main_vpc.public_security_group_id
  private_sg_id      = module.main_vpc.private_security_group_id
  private_route_table_id = module.main_vpc.private_route_table_id

  alb_port              = var.alb_port
  alb_protocol          = var.alb_protocol
  target_group_port     = var.target_group_port
  target_group_protocol = var.target_group_protocol

  # --- ECS Specific Variables ---
  cluster_name    = var.cluster_name
  services_config = var.services_config

  account_username = var.account_username
  region           = var.region
  environment      = var.environment
  project          = var.project

  depends_on = [module.main_vpc, module.rds]
}

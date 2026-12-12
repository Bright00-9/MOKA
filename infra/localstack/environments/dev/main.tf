module "vpc" {
  source = "../../modules/networking"

  project_name = "moka"
  environment  = "dev"
  vpc_cidr     = "10.20.0.0/16"
  az_count     = 2
}

module "security_groups" {
  source = "../../modules/sg"

  project_name            = "moka"
  environment             = "dev"
  vpc_id                  = module.vpc.vpc_id
  backend_container_port  = 4000
  rds_port                = 5432
}

module "secrets_manager" {
  source = "../../modules/secrets"

  project_name            = "moka"
  environment             = "dev"
  jwt_secret              = var.jwt_secret
  paystack_secret_key     = var.paystack_secret_key
  paystack_webhook_secret = var.paystack_webhook_secret
  firebase_private_key    = var.firebase_private_key
  db_address              = module.rds.db_address
  db_password             = var.db_password
  db_username             = var.db_username
  db_name                 = var.db_name
}

module "iam" {
  source = "../../modules/iam"

  project_name                = "moka"
  environment                 = "dev"
  database_url_arn            = module.secrets_manager.database_url_arn
  jwt_secret_arn              = module.secrets_manager.jwt_secret_arn
  paystack_secret_key_arn     = module.secrets_manager.paystack_secret_key_arn
  paystack_webhook_secret_arn = module.secrets_manager.paystack_webhook_secret_arn
  firebase_private_key_arn    = module.secrets_manager.firebase_private_key_arn

}

module "load_balancer" {
  source = "../../modules/load-balancer"

  project_name            = "moka"
  environment             = "dev"
  vpc_id                  = module.vpc.vpc_id
  public_subnet_ids       = module.vpc.public_subnet_ids
  security_group_alb_id   = module.security_groups.alb_sg_id
  security_group_rds_id   = module.security_groups.rds_sg_id
  backend_container_port  = 4000
}

module "rds" {
  source = "../../modules/database"

  project_name            = "moka"
  environment             = "dev"
  vpc_id                  = module.vpc.vpc_id
  isolated_subnet_ids     = module.vpc.isolated_subnet_ids
  security_group_rds_ids  = [module.security_groups.rds_sg_id]
  db_name                 = module.secrets_manager.db_name
  db_username             = module.secrets_manager.db_username
  db_password             = module.secrets_manager.db_password
  db_instance_class       = "db.t3.micro"
}

module "ecr" {
  source = "../../modules/registry"

  project_name = "moka"
  environment  = "dev"
}

module "ecs" {
  source = "../../modules/ecs"

  project_name            = "moka"
  environment             = "dev"
  vpc_id                  = module.vpc.vpc_id
  public_subnet_ids       = module.vpc.public_subnet_ids
  security_group_alb_id   = module.security_groups.alb_sg_id
  security_group_rds_id   = module.security_groups.rds_sg_id
  backend_container_port  = 4000
  ecr_repository_url      = module.ecr.ecr_repository_url
  database_url_arn        = module.secrets_manager.database_url_arn
  jwt_secret_arn          = module.secrets_manager.jwt_secret_arn
  paystack_secret_key_arn = module.secrets_manager.paystack_secret_key_arn
  paystack_webhook_secret_arn = module.secrets_manager.paystack_webhook_secret_arn
  firebase_private_key_arn    = module.secrets_manager.firebase_private_key_arn
}




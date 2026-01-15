# Terraform AWS Starter - Main Configuration

terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  # Uncomment and configure backend for remote state
  # backend "s3" {
  #   bucket         = "my-terraform-state-bucket"
  #   key            = "terraform.tfstate"
  #   region         = "us-east-1"
  #   dynamodb_table = "terraform-state-lock"
  #   encrypt        = true
  # }
}

provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      Project     = var.project_name
      Environment = var.environment
      ManagedBy   = "Terraform"
    }
  }
}

# VPC Module
module "vpc" {
  source = "./modules/vpc"

  name            = "${var.project_name}-${var.environment}"
  vpc_cidr        = var.vpc_cidr
  azs             = var.availability_zones
  public_subnets  = var.public_subnets
  private_subnets = var.private_subnets

  enable_nat_gateway = var.enable_nat_gateway
  enable_vpn_gateway = var.enable_vpn_gateway
  enable_flow_logs   = var.enable_vpc_flow_logs

  tags = {
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

# EKS Module (optional - enable with create_eks variable)
module "eks" {
  count  = var.create_eks ? 1 : 0
  source = "./modules/eks"

  cluster_name    = "${var.project_name}-${var.environment}"
  cluster_version = var.eks_cluster_version
  vpc_id          = module.vpc.vpc_id
  subnet_ids      = module.vpc.private_subnets

  endpoint_private_access = var.eks_endpoint_private_access
  endpoint_public_access  = var.eks_endpoint_public_access

  enable_irsa = var.eks_enable_irsa

  node_groups = var.eks_node_groups

  tags = {
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

# RDS Module (optional - enable with create_rds variable)
module "rds" {
  count  = var.create_rds ? 1 : 0
  source = "./modules/rds"

  identifier     = "${var.project_name}-${var.environment}-db"
  engine         = var.rds_engine
  engine_version = var.rds_engine_version
  instance_class = var.rds_instance_class
  database_name  = var.rds_database_name
  username       = var.rds_username
  password       = var.rds_password

  vpc_id              = module.vpc.vpc_id
  subnet_ids          = module.vpc.private_subnets
  allowed_cidr_blocks = module.vpc.private_subnet_cidrs

  multi_az                = var.rds_multi_az
  storage_encrypted       = var.rds_storage_encrypted
  backup_retention_period = var.rds_backup_retention_period

  tags = {
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

# S3 Module (optional - enable with create_s3 variable)
module "s3" {
  count  = var.create_s3 ? 1 : 0
  source = "./modules/s3"

  name_prefix        = "${var.project_name}-${var.environment}"
  versioning_enabled = var.s3_versioning_enabled
  logging_enabled    = var.s3_logging_enabled

  lifecycle_rules = var.s3_lifecycle_rules

  tags = {
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

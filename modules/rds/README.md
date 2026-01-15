# RDS Module

This module creates a production-ready RDS database instance with encryption and automated backups.

## Features

- Multi-AZ RDS with automatic backups
- Encrypted storage (KMS)
- Enhanced monitoring enabled
- Automated minor version upgrades
- CloudWatch alarms for CPU and storage
- Parameter groups for custom configuration
- Security group with least-privilege access

## Usage

```hcl
module "rds" {
  source = "./modules/rds"

  identifier      = "mydb"
  engine          = "postgres"
  engine_version  = "15.4"
  instance_class  = "db.t3.small"
  database_name   = "myapp"
  username        = "admin"
  password        = var.db_password

  vpc_id              = module.vpc.vpc_id
  subnet_ids          = module.vpc.private_subnets
  allowed_cidr_blocks = module.vpc.private_subnet_cidrs

  multi_az          = true
  storage_encrypted = true

  tags = {
    Environment = "production"
  }
}
```

## Requirements

| Name | Version |
|------|---------|
| terraform | >= 1.5.0 |
| aws | ~> 5.0 |

## Outputs

| Name | Description |
|------|-------------|
| db_instance_endpoint | Connection endpoint |
| db_instance_address | Database address |
| connection_string | Full connection string (sensitive) |

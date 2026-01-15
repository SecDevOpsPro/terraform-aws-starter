# Example: Simple VPC Setup

This example creates a basic VPC with public and private subnets.

## Usage

```bash
cd examples/simple-vpc
terraform init
terraform plan
terraform apply
```

## Configuration

```hcl
module "vpc" {
  source = "../../modules/vpc"

  name            = "simple-vpc"
  vpc_cidr        = "10.0.0.0/16"
  azs             = ["us-east-1a", "us-east-1b"]
  public_subnets  = ["10.0.1.0/24", "10.0.2.0/24"]
  private_subnets = ["10.0.11.0/24", "10.0.12.0/24"]

  enable_nat_gateway = true
  enable_vpn_gateway = false
  enable_flow_logs   = true

  tags = {
    Environment = "dev"
    Example     = "simple-vpc"
  }
}

output "vpc_id" {
  value = module.vpc.vpc_id
}

output "private_subnets" {
  value = module.vpc.private_subnets
}
```

## Resources Created

- 1 VPC
- 2 Public Subnets
- 2 Private Subnets
- 2 NAT Gateways
- 1 Internet Gateway
- VPC Flow Logs

## Cost Estimate

- NAT Gateways: ~$64/month (2 x $32)
- Data transfer: Variable
- **Total: ~$64/month**

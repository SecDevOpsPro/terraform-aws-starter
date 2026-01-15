# VPC Module

This module creates a production-ready VPC with public and private subnets across multiple availability zones.

## Features

- Multi-AZ deployment with public and private subnets
- NAT Gateway for private subnet internet access
- VPC Flow Logs for network monitoring
- Internet Gateway for public subnet connectivity
- Customizable CIDR blocks
- Optional VPN Gateway support

## Usage

```hcl
module "vpc" {
  source = "./modules/vpc"

  name            = "my-vpc"
  vpc_cidr        = "10.0.0.0/16"
  azs             = ["us-east-1a", "us-east-1b"]
  public_subnets  = ["10.0.1.0/24", "10.0.2.0/24"]
  private_subnets = ["10.0.11.0/24", "10.0.12.0/24"]

  enable_nat_gateway = true
  enable_flow_logs   = true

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

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| name | Name prefix for VPC resources | `string` | `"main"` | no |
| vpc_cidr | CIDR block for VPC | `string` | `"10.0.0.0/16"` | no |
| azs | List of availability zones | `list(string)` | `[]` | no |
| public_subnets | List of public subnet CIDR blocks | `list(string)` | `[]` | no |
| private_subnets | List of private subnet CIDR blocks | `list(string)` | `[]` | no |
| enable_nat_gateway | Enable NAT Gateway for private subnets | `bool` | `true` | no |
| enable_vpn_gateway | Enable VPN Gateway | `bool` | `false` | no |
| enable_flow_logs | Enable VPC Flow Logs | `bool` | `true` | no |

## Outputs

| Name | Description |
|------|-------------|
| vpc_id | ID of the VPC |
| public_subnets | List of public subnet IDs |
| private_subnets | List of private subnet IDs |
| nat_gateway_ids | List of NAT Gateway IDs |

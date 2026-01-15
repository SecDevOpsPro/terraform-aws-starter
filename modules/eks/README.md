# EKS Module

This module creates a production-grade Amazon EKS cluster with managed node groups.

## Features

- Production-grade EKS cluster configuration
- Managed node groups with auto-scaling
- IRSA (IAM Roles for Service Accounts) enabled
- KMS encryption for secrets
- CloudWatch logging for control plane
- EKS addons (VPC CNI, CoreDNS, kube-proxy)
- OIDC provider for service account authentication

## Usage

```hcl
module "eks" {
  source = "./modules/eks"

  cluster_name    = "my-cluster"
  cluster_version = "1.28"
  vpc_id          = module.vpc.vpc_id
  subnet_ids      = module.vpc.private_subnets

  node_groups = {
    general = {
      instance_types = ["t3.medium"]
      min_size       = 2
      max_size       = 10
      desired_size   = 3
    }
  }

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
| cluster_endpoint | Endpoint for EKS control plane |
| cluster_certificate_authority_data | Base64 encoded certificate data |
| cluster_oidc_issuer_url | OIDC issuer URL |

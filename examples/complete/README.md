# Example: Complete Infrastructure

This example demonstrates a complete infrastructure setup with VPC, EKS, RDS, and S3.

## Overview

This configuration creates:

- Multi-AZ VPC with public/private subnets
- EKS cluster with managed node group
- PostgreSQL RDS instance
- S3 bucket with lifecycle policies

## Usage

```bash
cd examples/complete
terraform init
terraform plan
terraform apply
```

## Configuration

See [main.tf](main.tf) for the complete configuration.

## Architecture

```
┌─────────────────────────────────────────────────┐
│                   VPC (10.0.0.0/16)             │
│  ┌──────────────┐        ┌──────────────┐       │
│  │ Public Subnet│        │Private Subnet│       │
│  │ NAT Gateway  │───────▶│ EKS Nodes    │       │
│  └──────────────┘        │ RDS Instance │       │
│                          └──────────────┘       │
└─────────────────────────────────────────────────┘
                    │
                    ▼
            ┌──────────────┐
            │  S3 Bucket   │
            └──────────────┘
```

## Post-Deployment Steps

### Configure kubectl

```bash
aws eks update-kubeconfig \
  --region us-east-1 \
  --name $(terraform output -raw eks_cluster_id)
```

### Connect to RDS

```bash
# Get connection details
terraform output rds_instance_endpoint

# Connect using psql
psql $(terraform output -raw rds_connection_string)
```

### Access S3

```bash
# List bucket contents
aws s3 ls s3://$(terraform output -raw s3_bucket_id)
```

## Cost Estimate

- VPC + NAT Gateways: ~$64/month
- EKS Control Plane: ~$73/month
- EKS Worker Nodes (3x t3.medium): ~$90/month
- RDS (db.t3.small, Multi-AZ): ~$60/month
- S3: ~$1/month (minimal usage)
- **Total: ~$288/month**

## Cleanup

```bash
terraform destroy
```

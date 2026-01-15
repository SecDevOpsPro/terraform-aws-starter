# Quick Start Guide

This guide will help you get started with the Terraform AWS Starter Template.

## Prerequisites

Before you begin, ensure you have:

1. **Terraform** >= 1.5.0 installed ([Download](https://www.terraform.io/downloads))
2. **AWS CLI** configured with credentials ([Setup Guide](https://docs.aws.amazon.com/cli/latest/userguide/cli-configure-quickstart.html))
3. **AWS Account** with appropriate permissions
4. **Git** for cloning the repository

## Step 1: Clone the Repository

```bash
git clone https://github.com/SecDevOpsPro/terraform-aws-starter.git
cd terraform-aws-starter
```

## Step 2: Configure Variables

Copy the example variables file and customize it:

```bash
cp terraform.tfvars.example terraform.tfvars
```

Edit `terraform.tfvars` with your preferred settings:

```hcl
aws_region   = "us-east-1"
project_name = "my-project"
environment  = "dev"

# Enable the resources you need
create_eks = true
create_rds = true
create_s3  = true

# Set RDS password
rds_password = "YourSecurePasswordHere"  # Or use TF_VAR_rds_password
```

## Step 3: Configure Backend (Optional but Recommended)

For production use, configure remote state storage. Edit `main.tf` and uncomment the backend configuration:

```hcl
backend "s3" {
  bucket         = "my-terraform-state-bucket"
  key            = "terraform.tfstate"
  region         = "us-east-1"
  dynamodb_table = "terraform-state-lock"
  encrypt        = true
}
```

Create the S3 bucket and DynamoDB table first:

```bash
# Create state bucket
aws s3 mb s3://my-terraform-state-bucket --region us-east-1
aws s3api put-bucket-versioning \
  --bucket my-terraform-state-bucket \
  --versioning-configuration Status=Enabled

# Create lock table
aws dynamodb create-table \
  --table-name terraform-state-lock \
  --attribute-definitions AttributeName=LockID,AttributeType=S \
  --key-schema AttributeName=LockID,KeyType=HASH \
  --provisioned-throughput ReadCapacityUnits=5,WriteCapacityUnits=5 \
  --region us-east-1
```

## Step 4: Initialize Terraform

```bash
terraform init
```

This will download the required providers and initialize the backend.

## Step 5: Review the Plan

```bash
terraform plan
```

Review the resources that will be created. Ensure everything looks correct.

## Step 6: Apply the Configuration

```bash
terraform apply
```

Type `yes` when prompted to create the resources.

## Step 7: Access Your Resources

### VPC

```bash
# Get VPC ID
terraform output vpc_id
```

### EKS (if enabled)

```bash
# Configure kubectl
aws eks update-kubeconfig \
  --region $(terraform output -raw aws_region) \
  --name $(terraform output -raw eks_cluster_id)

# Verify connection
kubectl get nodes
```

### RDS (if enabled)

```bash
# Get connection details
terraform output rds_instance_endpoint
terraform output -raw rds_connection_string
```

### S3 (if enabled)

```bash
# Get bucket name
terraform output s3_bucket_id
```

## Cleanup

When you're done, destroy all resources:

```bash
terraform destroy
```

**Warning:** This will delete all resources created by Terraform. Make sure you have backups of any important data.

## Next Steps

- Review individual module documentation in `modules/*/README.md`
- Customize module configurations for your needs
- Set up CI/CD pipeline (see README.md for examples)
- Configure monitoring and alerting
- Review security settings

## Common Issues

### Issue: Insufficient Permissions

**Solution:** Ensure your AWS credentials have permissions to create VPCs, EC2 instances, RDS, S3, and IAM roles.

### Issue: Resource Limits

**Solution:** Check your AWS service quotas. You may need to request increases for certain resources.

### Issue: RDS Password Required

**Solution:** Set the password via environment variable:

```bash
export TF_VAR_rds_password="YourSecurePassword"
```

### Issue: EKS Cluster Access

**Solution:** Ensure your IAM user/role is mapped in the EKS cluster:

```bash
kubectl edit configmap aws-auth -n kube-system
```

## Getting Help

- Check the [main README](README.md) for detailed documentation
- Review [CHANGELOG.md](CHANGELOG.md) for version history
- Contact: <contact@secdevopspro.com>
- Website: <https://secdevopspro.com>

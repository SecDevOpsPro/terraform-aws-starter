# S3 Module

This module creates secure S3 buckets with encryption, versioning, and lifecycle policies.

## Features

- Versioning enabled
- Server-side encryption (AES-256 or KMS)
- Lifecycle policies for cost optimization
- Access logging configured
- Public access blocking enabled by default
- Optional replication support
- Intelligent tiering support
- CORS configuration

## Usage

```hcl
module "s3" {
  source = "./modules/s3"

  name_prefix        = "my-app"
  versioning_enabled = true
  logging_enabled    = true

  lifecycle_rules = [
    {
      id      = "transition-to-ia"
      enabled = true
      transitions = [
        {
          days          = 90
          storage_class = "STANDARD_IA"
        }
      ]
    }
  ]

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
| bucket_id | ID of the S3 bucket |
| bucket_arn | ARN of the S3 bucket |
| bucket_domain_name | Domain name of the bucket |

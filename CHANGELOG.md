# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.0.0] - 2026-01-15

### Added

- Initial release of Terraform AWS Starter Template
- VPC module with multi-AZ support
  - Public and private subnets
  - NAT Gateway configuration
  - VPC Flow Logs
  - Internet Gateway
  - Route tables
- EKS module for Kubernetes cluster
  - Managed node groups with auto-scaling
  - IRSA (IAM Roles for Service Accounts) support
  - Cluster encryption with KMS
  - CloudWatch logging
  - EKS addons (VPC CNI, CoreDNS, kube-proxy)
- RDS module for database deployment
  - Multi-AZ support
  - Encrypted storage with KMS
  - Enhanced monitoring
  - Automated backups
  - CloudWatch alarms
  - Parameter groups
- S3 module for object storage
  - Server-side encryption (AES-256/KMS)
  - Versioning enabled
  - Lifecycle policies
  - Access logging
  - Public access blocking
  - Replication support
  - Intelligent tiering option
- Root configuration with example usage
- Comprehensive documentation in README.md

### Security

- All resources created with encryption by default
- Security groups follow least-privilege principle
- VPC Flow Logs enabled by default
- S3 buckets are private by default
- KMS encryption for RDS and EKS
- IAM policies scoped to minimum required permissions

## [Unreleased]

### Planned

- Add example for using AWS Secrets Manager for credentials
- Add monitoring and alerting examples
- Add cost optimization recommendations
- Add multi-region deployment examples
- Add disaster recovery configurations

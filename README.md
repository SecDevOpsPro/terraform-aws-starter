# Terraform AWS Starter Template

**Production-ready Terraform modules for AWS infrastructure**

A curated collection of Terraform modules for bootstrapping AWS infrastructure with security, scalability, and best practices built-in.

## 🚀 Quick Start

```bash
git clone https://github.com/SecDevOpsPro/terraform-aws-starter.git
cd terraform-aws-starter
terraform init
terraform plan
```

## 📦 What's Included

### VPC Module (`modules/vpc/`)

- Multi-AZ VPC with public/private subnets
- NAT Gateway for private subnet internet access
- VPC Flow Logs enabled by default
- Customizable CIDR blocks

### EKS Cluster (`modules/eks/`)

- Production-grade EKS cluster configuration
- Managed node groups with auto-scaling
- IRSA (IAM Roles for Service Accounts) enabled
- Pod security policies and network policies

### RDS Database (`modules/rds/`)

- Multi-AZ RDS with automatic backups
- Encrypted storage (KMS)
- Enhanced monitoring enabled
- Automated minor version upgrades

### S3 Bucket (`modules/s3/`)

- Versioning enabled
- Server-side encryption (AES-256 or KMS)
- Lifecycle policies for cost optimization
- Access logging configured

## 🏗️ Architecture

```text
┌─────────────────────────────────────────────────────────────┐
│                         AWS Account                         │
│  ┌────────────────────────────────────────────────────────┐ │
│  │                    VPC (10.0.0.0/16)                   │ │
│  │  ┌──────────────────┐    ┌──────────────────┐          │ │
│  │  │  Public Subnet   │    │  Private Subnet  │          │ │
│  │  │  (NAT Gateway)   │──▶│  (EKS Nodes)     │          │ │
│  │  └──────────────────┘    └──────────────────┘          │ │
│  │  ┌──────────────────┐    ┌──────────────────┐          │ │
│  │  │  Public Subnet   │    │  Private Subnet  │          │ │
│  │  │  (ALB)           │──▶│  (RDS)           │          │ │
│  │  └──────────────────┘    └──────────────────┘          │ │
│  └────────────────────────────────────────────────────────┘ │
└─────────────────────────────────────────────────────────────┘
```

## 📝 Usage Example

```hcl
module "vpc" {
  source = "./modules/vpc"

  vpc_cidr = "10.0.0.0/16"
  azs      = ["eu-west-1a", "eu-west-1b"]

  public_subnets  = ["10.0.1.0/24", "10.0.2.0/24"]
  private_subnets = ["10.0.11.0/24", "10.0.12.0/24"]

  enable_nat_gateway = true
  enable_vpn_gateway = false

  tags = {
    Environment = "production"
    ManagedBy   = "Terraform"
  }
}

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
}
```

## 🔒 Security Best Practices

✅ **Included by Default:**

- All S3 buckets are private and encrypted
- RDS instances use encrypted storage
- VPC Flow Logs enabled for network monitoring
- Security groups follow least-privilege principle
- IAM policies scoped to minimum required permissions
- CloudWatch logging enabled for all resources

## 🛠️ Prerequisites

- Terraform >= 1.5.0
- AWS CLI configured with appropriate credentials
- AWS account with necessary permissions
- State backend configured (recommended: S3 + DynamoDB)

## 📚 Module Documentation

| Module | Description | Inputs | Outputs |
| ------ | ----------- | ------ | ------- |
| [vpc](modules/vpc/) | Multi-AZ VPC setup | CIDR, subnets, NAT | VPC ID, subnet IDs |
| [eks](modules/eks/) | EKS cluster | Version, node groups | Cluster endpoint, CA cert |
| [rds](modules/rds/) | PostgreSQL/MySQL RDS | Instance class, storage | Endpoint, connection string |
| [s3](modules/s3/) | Secure S3 buckets | Bucket name, lifecycle | Bucket ARN, domain name |

## 🚦 CI/CD Integration

### GitLab CI Example

```yaml
stages:
  - validate
  - plan
  - apply

terraform:validate:
  stage: validate
  script:
    - terraform init -backend=false
    - terraform validate
    - terraform fmt -check

terraform:plan:
  stage: plan
  script:
    - terraform init
    - terraform plan -out=plan.tfplan
  artifacts:
    paths:
      - plan.tfplan

terraform:apply:
  stage: apply
  script:
    - terraform apply plan.tfplan
  when: manual
  only:
    - main
```

## 📊 Cost Estimation

Typical monthly costs (us-east-1):

- VPC with NAT Gateway: ~$32/month
- EKS Control Plane: $73/month
- t3.medium nodes (3x): ~$90/month
- RDS db.t3.small: ~$30/month
- **Total: ~$225/month** (excluding data transfer)

Use [Infracost](https://www.infracost.io/) for detailed cost breakdowns.

## 🤝 Professional Support

Need help implementing Infrastructure as Code for your organization?

**SecDevOpsPro** offers enterprise IaC consulting services:

- Custom Terraform module development
- Multi-cloud infrastructure design (AWS, GCP, Azure)
- State management and CI/CD integration
- Team training and best practices workshops

👉 **[Learn more about our Infrastructure as Code services](https://secdevopspro.com/service-iac/?utm_source=github&utm_medium=terraform-starter&utm_campaign=repo-link)**

📧 [contact@secdevopspro.com](mailto:contact@secdevopspro.com) | 🌐 [secdevopspro.com](https://secdevopspro.com)

## 📄 License

MIT License - see [LICENSE](LICENSE) file for details.

## 🌟 Contributing

Contributions welcome! Please:

1. Fork the repository
2. Create a feature branch
3. Submit a pull request with clear description

## 📝 Changelog

See [CHANGELOG.md](CHANGELOG.md) for version history.

---

**Maintained by [SecDevOpsPro](https://github.com/SecDevOpsPro)** | DevOps Consultancy | EU-based 🇪🇺

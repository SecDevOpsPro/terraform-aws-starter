#!/bin/bash
# Terraform AWS Starter - Setup Script
# This script helps initialize the Terraform environment

set -e

echo "🚀 Terraform AWS Starter - Setup Script"
echo "========================================"
echo ""

# Check prerequisites
echo "Checking prerequisites..."

# Check Terraform
if ! command -v terraform &> /dev/null; then
    echo "❌ Terraform is not installed. Please install Terraform >= 1.5.0"
    echo "   Download: https://www.terraform.io/downloads"
    exit 1
fi

TERRAFORM_VERSION=$(terraform version -json | grep -o '"terraform_version":"[^"]*' | cut -d'"' -f4)
echo "✅ Terraform $TERRAFORM_VERSION found"

# Check AWS CLI
if ! command -v aws &> /dev/null; then
    echo "⚠️  AWS CLI is not installed. Install it for better experience"
    echo "   Download: https://aws.amazon.com/cli/"
else
    echo "✅ AWS CLI found"
fi

echo ""
echo "Setting up configuration..."

# Copy example tfvars if it doesn't exist
if [ ! -f terraform.tfvars ]; then
    cp terraform.tfvars.example terraform.tfvars
    echo "✅ Created terraform.tfvars from example"
    echo "   Please edit terraform.tfvars with your settings"
else
    echo "ℹ️  terraform.tfvars already exists"
fi

echo ""
echo "Initializing Terraform..."
terraform init

echo ""
echo "✅ Setup complete!"
echo ""
echo "Next steps:"
echo "1. Edit terraform.tfvars with your configuration"
echo "2. Set RDS password: export TF_VAR_rds_password='YourSecurePassword'"
echo "3. Review the plan: terraform plan"
echo "4. Apply changes: terraform apply"
echo ""
echo "For detailed instructions, see QUICKSTART.md"

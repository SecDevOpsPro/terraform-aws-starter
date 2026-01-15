# Makefile for Terraform AWS Starter

.PHONY: help init validate plan apply destroy fmt clean docs

help: ## Show this help message
	@echo 'Usage: make [target]'
	@echo ''
	@echo 'Available targets:'
	@awk 'BEGIN {FS = ":.*?## "} /^[a-zA-Z_-]+:.*?## / {printf "  %-15s %s\n", $$1, $$2}' $(MAKEFILE_LIST)

init: ## Initialize Terraform
	terraform init

validate: fmt ## Validate Terraform configuration
	terraform validate

plan: ## Generate and show Terraform plan
	terraform plan

apply: ## Apply Terraform configuration
	terraform apply

destroy: ## Destroy Terraform-managed infrastructure
	terraform destroy

fmt: ## Format Terraform files
	terraform fmt -recursive

clean: ## Clean Terraform files
	rm -rf .terraform/
	rm -f .terraform.lock.hcl
	rm -f tfplan
	rm -f terraform.tfstate*

docs: ## Generate documentation
	@echo "Generating documentation..."
	@for dir in modules/*; do \
		echo "Processing $$dir..."; \
		terraform-docs markdown table $$dir > $$dir/README.md; \
	done

lint: ## Run tflint
	tflint --recursive

security: ## Run security scan with tfsec
	tfsec .

all: fmt validate plan ## Run fmt, validate, and plan

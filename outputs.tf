# Terraform AWS Starter - Outputs

# VPC Outputs
output "vpc_id" {
  description = "ID of the VPC"
  value       = module.vpc.vpc_id
}

output "vpc_cidr" {
  description = "CIDR block of the VPC"
  value       = module.vpc.vpc_cidr
}

output "public_subnet_ids" {
  description = "List of public subnet IDs"
  value       = module.vpc.public_subnets
}

output "private_subnet_ids" {
  description = "List of private subnet IDs"
  value       = module.vpc.private_subnets
}

output "nat_gateway_ids" {
  description = "List of NAT Gateway IDs"
  value       = module.vpc.nat_gateway_ids
}

# EKS Outputs
output "eks_cluster_id" {
  description = "EKS cluster ID"
  value       = var.create_eks ? module.eks[0].cluster_id : null
}

output "eks_cluster_endpoint" {
  description = "Endpoint for EKS control plane"
  value       = var.create_eks ? module.eks[0].cluster_endpoint : null
}

output "eks_cluster_certificate_authority_data" {
  description = "Base64 encoded certificate data for EKS cluster"
  value       = var.create_eks ? module.eks[0].cluster_certificate_authority_data : null
  sensitive   = true
}

output "eks_cluster_oidc_issuer_url" {
  description = "OIDC issuer URL for EKS cluster"
  value       = var.create_eks ? module.eks[0].cluster_oidc_issuer_url : null
}

output "eks_node_security_group_id" {
  description = "Security group ID attached to EKS nodes"
  value       = var.create_eks ? module.eks[0].node_security_group_id : null
}

# RDS Outputs
output "rds_instance_endpoint" {
  description = "RDS instance endpoint"
  value       = var.create_rds ? module.rds[0].db_instance_endpoint : null
}

output "rds_instance_address" {
  description = "RDS instance address"
  value       = var.create_rds ? module.rds[0].db_instance_address : null
}

output "rds_instance_port" {
  description = "RDS instance port"
  value       = var.create_rds ? module.rds[0].db_instance_port : null
}

output "rds_database_name" {
  description = "RDS database name"
  value       = var.create_rds ? module.rds[0].db_instance_name : null
}

output "rds_connection_string" {
  description = "RDS connection string"
  value       = var.create_rds ? module.rds[0].connection_string : null
  sensitive   = true
}

# S3 Outputs
output "s3_bucket_id" {
  description = "ID of the S3 bucket"
  value       = var.create_s3 ? module.s3[0].bucket_id : null
}

output "s3_bucket_arn" {
  description = "ARN of the S3 bucket"
  value       = var.create_s3 ? module.s3[0].bucket_arn : null
}

output "s3_bucket_domain_name" {
  description = "Domain name of the S3 bucket"
  value       = var.create_s3 ? module.s3[0].bucket_domain_name : null
}

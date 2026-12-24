variable "aws_region" {
  description = "AWS region for EKS"
  type        = string
  default     = "us-east-1" # Matches ajayherobucket to avoid cross-region S3 egress
}

variable "cluster_name" {
  description = "Name of the EKS cluster"
  type        = string
  default     = "streaming-app-eks"
}

variable "cluster_version" {
  description = "Kubernetes minor version"
  type        = string
  default     = "1.36" # Standard support through Aug 2, 2027
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "environment" {
  description = "Deployment environment label"
  type        = string
  default     = "dev"
}

variable "admin_cidr" {
  description = "Your public IP in /32 CIDR format allowed to reach the EKS API endpoint"
  type        = string
  # Pass via terraform.tfvars or -var="admin_cidr=<YOUR_IP>/32" (avoid committing personal IPs)
}

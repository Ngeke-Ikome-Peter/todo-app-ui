# AWS configuration
variable "aws_region" {
  description = "AWS region where resources will be created"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Name prefix for all project resources"
  type        = string
  default     = "devops-capstone"
}

# Unique AWS Account ID for bucket naming
variable "account_id" {
  description = "AWS account ID used to generate unique S3 bucket names"
  type        = string
}

# EC2 configuration
variable "instance_type" {
  description = "EC2 instance type for app and Jenkins servers"
  type        = string
  default     = "t3.micro"
}

variable "key_pair_name" {
  description = "AWS EC2 key pair name for SSH access"
  type        = string
  default     = "final-keypair"
}

variable "ami_id" {
  description = "Amazon Machine Image ID (Ubuntu recommended)"
  type        = string
  default     = "ami-0ecb62995f68bb549" # Ubuntu 24.04 (us-east-1)
}

# Networking
variable "vpc_cidr" {
  description = "VPC CIDR block"
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidr" {
  description = "Public subnet CIDR block"
  type        = string
  default     = "10.0.1.0/24"
}


# --- General Project Variables (Passed from Root) ---
variable "account_username" {
  description = "The username or identifier for resource naming convention."
  type        = string
}

variable "region" {
  description = "The AWS region where this ALB will be provisioned."
  type        = string
}

variable "environment" {
  description = "The environment (e.g., 'dev', 'prod', 'staging') for resource tagging and naming."
  type        = string
}

variable "project" {
  description = "The project name for resource tagging."
  type        = string
}

# --- VPC Module Outputs (Inputs to this module) ---
variable "vpc_id" {
  description = "The ID of the VPC where the ALB and instances will be deployed."
  type        = string
}

variable "public_subnet_ids" {
  description = "A list of public subnet IDs for the ALB."
  type        = list(string)
}

variable "private_subnet_ids" {
  description = "A list of private subnet IDs for the Auto Scaling Group instances."
  type        = list(string)
}

variable "public_sg_id" {
  description = "The ID of the public security group for the ALB."
  type        = string
}

variable "private_sg_id" {
  description = "The ID of the private security group for ASG instances."
  type        = string
}

# --- RDS Specific Variables ---
variable "db_name" {
  default = "myappdb"
}

variable "db_username" {
  default = "adminuser"
}

# Em produção, use AWS Secrets Manager. Para dev, passamos via var ou env.
variable "db_password" {
  description = "Senha mestre do RDS Aurora"
  sensitive   = true
}

// Generate a variable and use english
variable "cluster_identifier" {
    description = "Unique identifier for the RDS Aurora cluster"
    type        = string
    default     = "dev-aurora-cluster"
}

variable "engine" {
    description = "The database engine to use for the RDS cluster"
    type        = string
    default     = "aurora-postgresql"
}

variable "engine_mode" {
    description = "The engine mode for the RDS cluster (e.g., 'provisioned' for Serverless v2)"
    type        = string
    default     = "provisioned"
}

variable "engine_version" {
    description = "The version of the database engine to use for the RDS cluster"
    type        = string
    default     = "17.7"
}

variable "create_bastion" {
  description = "Define whether to create a bastion host for RDS access (true/false)"
  type        = bool
  default     = false
}
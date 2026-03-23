variable "account_username" {
  description = "Your username for resource naming."
}

variable "region" {
  description = "AWS region for resource provisioning."
}

variable "environment" {
  description = "Deployment environment (dev, prod, staging, etc.)."
}

variable "project" {
  description = "Project name for resource tagging."
}

# --- VPC Specific Variables ---
variable "vpc_name" {
  description = "A unique name suffix for this VPC (e.g., 'main', 'peering-target')."
  type        = string
}

variable "vpc_cidr_block" {
  description = "CIDR block for this VPC (e.g., '10.0.0.0/16' or '10.1.0.0/16')."
  type        = string
}

# --- Subnet CIDR Blocks for this VPC ---
variable "public_subnet_cidrs" {
  description = "List of CIDR blocks for public subnets in this VPC (e.g., ['10.0.1.0/24', '10.0.3.0/24'])."
  type        = list(string)
  validation {
    condition     = alltrue([for cidr in var.public_subnet_cidrs : can(regex("^((25[0-5]|2[0-4][0-9]|[01]?[0-9][0-9]?)\\.){3}(25[0-5]|2[0-4][0-9]|[01]?[0-9][0-9]?)\\/([0-9]|[12][0-9]|3[0-2])$", cidr))])
    error_message = "One or more provided public subnet CIDRs are not in a valid IPv4 CIDR format (e.g., '10.0.1.0/24')."
  }
}

variable "private_subnet_cidrs" {
  description = "List of CIDR blocks for private subnets in this VPC (e.g., ['10.0.2.0/24', '10.0.4.0/24'])."
  type        = list(string)
  validation {
    condition     = alltrue([for cidr in var.private_subnet_cidrs : can(regex("^((25[0-5]|2[0-4][0-9]|[01]?[0-9][0-9]?)\\.){3}(25[0-5]|2[0-4][0-9]|[01]?[0-9][0-9]?)\\/([0-9]|[12][0-9]|3[0-2])$", cidr))])
    error_message = "One or more provided private subnet CIDRs are not in a valid IPv4 CIDR format (e.g., '10.0.2.0/24')."
  }
}

# --- AZ Suffixes for Subnets ---
variable "public_azs" {
  description = "List of Availability Zone suffixes for public subnets (e.g., ['a', 'b']). Must match count of public_subnet_cidrs."
  type        = list(string)
  validation {
    condition     = length(var.public_azs) == length(var.public_subnet_cidrs)
    error_message = "The number of 'public_azs' must match the number of 'public_subnet_cidrs'."
  }
  validation {
    condition     = alltrue([for az_suffix in var.public_azs : can(regex("^[a-z]$", az_suffix))])
    error_message = "Public AZ suffixes must be single lowercase letters (e.g., 'a', 'b')."
  }
}

variable "private_azs" {
  description = "List of Availability Zone suffixes for private subnets (e.g., ['a', 'b']). Must match count of private_subnet_cidrs."
  type        = list(string)
  validation {
    condition     = length(var.private_azs) == length(var.private_subnet_cidrs)
    error_message = "The number of 'private_azs' must match the number of 'private_subnet_cidrs'."
  }
  validation {
    condition     = alltrue([for az_suffix in var.private_azs : can(regex("^[a-z]$", az_suffix))])
    error_message = "Private AZ suffixes must be single lowercase letters (e.g., 'a', 'b')."
  }
}

# --- ALB Specific Variables ---
variable "alb_port" {
  description = "The port for the ALB listener (e.g., 80 for HTTP, 443 for HTTPS)."
  type        = number
  default     = 80
}

variable "alb_protocol" {
  description = "The protocol for the ALB listener (e.g., 'HTTP', 'HTTPS')."
  type        = string
  default     = "HTTP"
}

# --- Target Group Specific Variables ---
variable "target_group_port" {
  description = "The port on the target instances where the application is listening."
  type        = number
  default     = 80
}

variable "target_group_protocol" {
  description = "The protocol to use for routing traffic to the targets."
  type        = string
  default     = "HTTP"
}

# --- ECS Specific Variables ---
variable "cluster_name" {
    description = "Name for the ECS cluster"
    type        = string
    default     = "ecs-cluster"
}

variable "services_config" {
  description = "map of service configurations, where the key is the service name and the value is an object containing container_port, cpu, memory, image, and desired_count"
  type = map(object({
    container_port = number
    cpu            = number
    memory         = number
    image          = string
    desired_count  = number
    path           = optional(string, "/") # Path for ALB, default is "/"
    priority       = optional(number, 1)   # Priority for ALB rules, default is 1
    env_vars       = map(string)
  }))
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
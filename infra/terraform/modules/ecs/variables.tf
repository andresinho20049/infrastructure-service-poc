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

variable "private_route_table_id" {
  description = "The ID of the private route table."
  type        = string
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
  default = {
    "api-backend" = {
      container_port = 8080
      cpu            = 256
      memory         = 512
      image          = "nginx:latest"
      desired_count  = 2
      path           = "/actuator/health"
      priority       = 1
      env_vars       = {}
    },
    "worker-app" = {
      container_port = 80
      cpu            = 256
      memory         = 512
      image          = "redis:alpine"
      desired_count  = 1
      path           = "/"
      priority       = 2
      env_vars       = {}
    }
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
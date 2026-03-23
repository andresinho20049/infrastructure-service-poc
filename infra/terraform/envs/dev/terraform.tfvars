# --- Global Project Variables ---
environment = "dev" # The deployment environment (e.g., 'dev', 'prod', 'staging')

# --- VPC Module Variables ---
vpc_name             = "main-vpc"
vpc_cidr_block       = "10.0.0.0/16"
public_subnet_cidrs  = ["10.0.1.0/24", "10.0.3.0/24"] # CIDRs for public subnets (e.g., AZa, AZb)
private_subnet_cidrs = ["10.0.2.0/24", "10.0.4.0/24"] # CIDRs for private subnets (e.g., AZa, AZb)
public_azs           = ["a", "b"]                     # AZ suffixes for public subnets
private_azs          = ["a", "b"]                     # AZ suffixes for private subnets

# --- ALB Module Variables ---
alb_name_suffix       = "lb-web" # A suffix for the ALB name
alb_port              = 80       # Listener port for the ALB (e.g., 80 for HTTP)
alb_protocol          = "HTTP"   # Listener protocol for the ALB (e.g., 'HTTP', 'HTTPS')
target_group_port     = 80       # Port on instances where the application listens
target_group_protocol = "HTTP"   # Protocol for target group health checks and traffic

# --- ECS Module Variables ---
cluster_name = "integrator-service-cluster" # Name for the ECS cluster
services_config = {

  "authorization-server" = {
    image             = "039287066861.dkr.ecr.us-east-1.amazonaws.com/integrator-service/authorization-server"
    cpu               = 512
    memory            = 1024
    container_port    = 9000
    desired_count     = 2
    path = "/actuator/health"
    priority          = 10
    env_vars = {
      AUTH_PORT        = "9000"
      AUTH_DB_HOST     = "dev-aurora-instance.c2jc42aqapus.us-east-1.rds.amazonaws.com"
      AUTH_DB_PORT     = "5432"
      AUTH_DB_NAME     = "auth_db"
      AUTH_DB_USER     = "postgres"
      AUTH_DB_PASSWORD = "postgrespassword"
      GATEWAY_HOST     = "http://oauth2-client-gateway.local:8080"
    }
  },

  "discovery-service" = {
    image             = "039287066861.dkr.ecr.us-east-1.amazonaws.com/integrator-service/discovery-service"
    cpu               = 512
    memory            = 1024
    container_port    = 8761
    desired_count     = 1
    path = "/actuator/health"
    priority          = 20
    env_vars = {
      EUREKA_PORT = "8761"
      EUREKA_HOST = "discovery-service.local"
    }
  },

  "oauth2-client-gateway" = {
    image             = "039287066861.dkr.ecr.us-east-1.amazonaws.com/integrator-service/oauth2-client-gateway"
    cpu               = 256
    memory            = 512
    container_port    = 8080
    desired_count     = 2
    path = "/actuator/health"
    priority          = 30
    env_vars = {
      GATEWAY_PORT       = "8080"
      EUREKA_HOST        = "discovery-service.local"
      EUREKA_PORT        = "8761"
      AUTHORIZATION_HOST = "http://authorization-server.local:9000"
    }
  },

  "pcm-spring-graphql" = {
    image             = "039287066861.dkr.ecr.us-east-1.amazonaws.com/integrator-service/pcm-spring-graphql"
    cpu               = 512
    memory            = 1024
    container_port    = 8081
    desired_count     = 2
    path = "/actuator/health"
    priority          = 40
    env_vars = {
      DATABASE_HOST = "dev-aurora-instance.c2jc42aqapus.us-east-1.rds.amazonaws.com"
      DATABASE_NAME = "app_db"
      DATABASE_PORT = "5432"
      EUREKA_HOST   = "discovery-service.local"
    }
  },

  "integration-hub" = {
    image             = "039287066861.dkr.ecr.us-east-1.amazonaws.com/integration-service/integration-hub"
    cpu               = 512
    memory            = 1024
    container_port    = 3000
    desired_count     = 2
    path = "/"
    priority          = 50
    env_vars = {
      GATEWAY_HOST = "oauth2-client-gateway.local"
    }
  }
}

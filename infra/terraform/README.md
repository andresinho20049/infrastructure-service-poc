[to go back](/infra/README.md)

## 🚀 AWS Infrastructure Deployment Guide

This project orchestrates a complete AWS infrastructure—including VPC, Aurora RDS, and an ECS Fargate cluster—using Terraform modules.

### 📂 Prerequisites

Ensure you have the following environment variables exported in your shell (as per your configuration script):

- `TF_VAR_ENVIRONMENT` (e.g., `dev`, `prod`)
    
- `TF_VAR_USERNAME`
    
- `TF_VAR_PROJECT_NAME`
    
- `TF_VAR_REGION`
    
- `TF_BACKEND_BUCKET`, `TF_BACKEND_KEY`, `TF_AWS_LOCK_DYNAMODB_TABLE`
    


### 🛠️ Step-by-Step Commands

#### 1. Initialization

Initialize the working directory and configure the remote S3 backend with DynamoDB state locking.

```
terraform init -reconfigure \
    -backend-config="bucket=$TF_BACKEND_BUCKET" \
    -backend-config="key=$TF_BACKEND_KEY" \
    -backend-config="region=$TF_VAR_REGION" \
    -backend-config="dynamodb_table=$TF_AWS_LOCK_DYNAMODB_TABLE" \
    -input=false
```

#### 2. Infrastructure Planning (Plan)

Generate an execution plan to preview the changes. This uses the environment-specific `.tfvars` file and injects global variables via CLI.


```
terraform plan \
    -var-file="./envs/$TF_VAR_ENVIRONMENT/terraform.tfvars" \
    -var="account_username=$TF_VAR_USERNAME" \
    -var="project=$TF_VAR_PROJECT_NAME" \
    -var="region=$TF_VAR_REGION" \
    -var="environment=$TF_VAR_ENVIRONMENT"
```

#### 3. Infrastructure Deployment (Apply)

Provision the resources on AWS.


```
terraform apply \
    -var-file="./envs/$TF_VAR_ENVIRONMENT/terraform.tfvars" \
    -var="account_username=$TF_VAR_USERNAME" \
    -var="project=$TF_VAR_PROJECT_NAME" \
    -var="region=$TF_VAR_REGION" \
    -var="environment=$TF_VAR_ENVIRONMENT" \
    -auto-approve
```

#### 4. Infrastructure Cleanup (Destroy)

Remove all managed resources to avoid unnecessary costs.


```
terraform destroy \
    -var-file="./envs/$TF_VAR_ENVIRONMENT/terraform.tfvars" \
    -var="account_username=$TF_VAR_USERNAME" \
    -var="project=$TF_VAR_PROJECT_NAME" \
    -var="region=$TF_VAR_REGION" \
    -var="environment=$TF_VAR_ENVIRONMENT" \
    -auto-approve
```


### 🔍 Technical Overview

- **VPC Module:** Provisions network isolation, public/private subnets, and security groups.
    
- **RDS Module:** Deploys an Aurora Cluster. It depends on the VPC module to ensure networking is ready.
    
- **ECS Module:** Deploys microservices (Authorization, Discovery, Gateway, GraphQL) into the private subnets, exposed via an ALB.
    

> **Note on `terraform.tfvars`:** > In your provided `terraform.tfvars`, there are references like `aws_rds_cluster.aurora.endpoint`. **Warning:** Terraform does not support resource references inside `.tfvars` files. These values should be passed as **outputs** from the RDS module to the ECS module within the `main.tf` file to work correctly.
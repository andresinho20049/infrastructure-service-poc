#!/bin/bash

# Configuration
AWS_REGION=${TF_VAR_REGION:-"us-east-1"}
AWS_ACCOUNT_ID=$(aws sts get-caller-identity --query Account --output text)
PROJECT_NAME="integration-service"
ENV="dev"

# 1. Authenticate Docker to ECR
echo "🔐 Logging into Amazon ECR..."
aws ecr get-login-password --region "$AWS_REGION" | docker login --username AWS --password-stdin "$AWS_ACCOUNT_ID.dkr.ecr.$AWS_REGION.amazonaws.com"

# Define services as "name|path" strings
SERVICES=(
  "authorization-server|./core/authorization-server"
  "discovery-service|./core/discovery-service"
  "oauth2-client-gateway|./core/oauth2-client-gateway"
  "pcm-spring-graphql|./services/project-cost-manager/pcm-spring-graphql"
  "integration-hub|./ui/integration-hub"
)

for ENTRY in "${SERVICES[@]}"; do
    # Split the string into name and path using IFS (Internal Field Separator)
    IFS="|" read -r SERVICE_NAME SERVICE_PATH <<< "$ENTRY"

    echo "------------------------------------------------------"
    echo "🚀 Processing Service: $SERVICE_NAME"
    echo "📂 Source Path: $SERVICE_PATH"
    echo "------------------------------------------------------"

    # Define the Repository URL
    REPO_URL="$AWS_ACCOUNT_ID.dkr.ecr.$AWS_REGION.amazonaws.com/$PROJECT_NAME/$SERVICE_NAME"

    # 2. Build the image
    # Note: Ensure the path contains a Dockerfile
    echo "📦 Building image..."
    docker build -t "$SERVICE_NAME" "$SERVICE_PATH"

    if [ $? -ne 0 ]; then
        echo "❌ Build failed for $SERVICE_NAME. Skipping..."
        continue
    fi

    # 3. Tag the image
    echo "🏷️ Tagging image..."
    docker tag "$SERVICE_NAME:latest" "$REPO_URL:latest"
    docker tag "$SERVICE_NAME:latest" "$REPO_URL:$(date +%Y%m%d%H%M%S)"

    # 4. Push to ECR
    echo "📤 Pushing to ECR..."
    docker push "$REPO_URL:latest"
    
    echo "✅ Finished $SERVICE_NAME"
done

echo "🎉 All images processed!"
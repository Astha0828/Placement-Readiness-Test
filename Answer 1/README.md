# Flask App on AWS EKS with CI/CD

## Prerequisites
- AWS CLI configured
- Terraform installed
- Docker installed
- Jenkins with AWS credentials
- kubectl installed

## Steps

### 1. Deploy AWS Infrastructure
cd terraform
terraform init
terraform apply

### 2. Build and Push Docker Image
cd app
docker build -t flask-app:latest .
docker tag flask-app:latest <ECR_REPO_URI>:latest
docker push <ECR_REPO_URI>:latest

### 3. Deploy on EKS
kubectl apply -f k8s/deployment.yaml
kubectl apply -f k8s/service.yaml

### 4. Access Service
kubectl get svc flask-service
# Use EXTERNAL-IP to access

### 5. CI/CD
- Jenkinsfile automates build, push, deploy

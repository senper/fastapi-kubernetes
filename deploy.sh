#!/bin/bash

# Build and push Docker image
docker build -t senper/fastapi-app:latest ./app
docker push senper/fastapi-app:latest

# Apply Kubernetes configurations
kubectl apply -f kubernetes/deployment.yaml
kubectl apply -f kubernetes/service.yaml

# Wait for deployment to be ready
kubectl rollout status deployment/fastapi-deployment

# Get service details
kubectl get svc fastapi-service


# Update image in deployment.yaml if using different registry
# Deploy to Kubernetes
kubectl apply -f kubernetes/deployment.yaml
kubectl apply -f kubernetes/service.yaml
kubectl apply -f kubernetes/ingress.yaml  # If you have ingress controller

# Check deployment status
kubectl get pods
kubectl get svc
kubectl get deployment

# View logs
kubectl logs -l app=fastapi-app

# Scale deployment
kubectl scale deployment fastapi-deployment --replicas=5
# Cow wisdom web server

## Prerequisites

```
sudo apt install fortune-mod cowsay -y
```

## How to use?

1. Run `./wisecow.sh`
2. Point the browser to server port (default 4499)

## What to expect?
![wisecow](https://github.com/nyrahul/wisecow/assets/9133227/8d6bfde3-4a5a-480e-8d55-3fef60300d98)

# Problem Statement
Deploy the wisecow application as a k8s app

## Requirement
1. Create Dockerfile for the image and corresponding k8s manifest to deploy in k8s env. The wisecow service should be exposed as k8s service.
2. Github action for creating new image when changes are made to this repo
3. [Challenge goal]: Enable secure TLS communication for the wisecow app.

## Expected Artifacts
1. Github repo containing the app with corresponding dockerfile, k8s manifest, any other artifacts needed.
2. Github repo with corresponding github action.
3. Github repo should be kept private and the access should be enabled for following github IDs: nyrahul

## Wisecow Application - Docker and Kubernetes Deployment

### Project Overview

This project demonstrates containerization and deployment of the Wisecow application using Docker and Kubernetes, with automated CI/CD through GitHub Actions.

### Technologies Used

- Docker
- Docker Hub
- Kubernetes
- GitHub Actions
- Self-hosted GitHub Actions Runner
- NGINX
- TLS/HTTPS

### Project Structure

```text
wisecow-kubernetes/
│
├── Dockerfile
├── wisecow.sh
├── .gitignore
│
├── k8s/
│   ├── deployment.yaml
│   ├── service.yaml
│   ├── nginx.conf
│   └── nginx-tls.yaml
│
└── .github/
    └── workflows/
        └── docker-build.yml
```

### 1. Docker Build

Build the Docker image:

```bash
docker build -t wisecow:1.0 .
```

Run the application:

```bash
docker run -d --name wisecow-container -p 4499:4499 wisecow:1.0
```

### 2. Docker Hub

The application image is published to Docker Hub:

**Image:** `ragaviraj/wisecow`

The GitHub Actions workflow publishes both the latest image and a commit-specific image tag.

### 3. Kubernetes Deployment

Apply the Deployment:

```bash
kubectl apply -f k8s/deployment.yaml
```

Apply the Service:

```bash
kubectl apply -f k8s/service.yaml
```

Verify the resources:

```bash
kubectl get pods
kubectl get deployments
kubectl get services
```

### 4. Continuous Integration and Continuous Deployment

GitHub Actions automates the following process whenever code is pushed to the main branch:

1. Checks out the repository.
2. Authenticates with Docker Hub using GitHub repository secrets.
3. Builds the Docker image.
4. Pushes the image to Docker Hub.
5. Runs the deployment job after the build succeeds.
6. Uses a self-hosted Windows runner to deploy the updated image to Docker Desktop Kubernetes.
7. Checks the Kubernetes rollout status.

Required GitHub repository secrets:

- `DOCKERHUB_USERNAME`
- `DOCKERHUB_TOKEN`

### 5. HTTPS/TLS Configuration

NGINX is configured as an HTTPS reverse proxy in front of the Wisecow application.

A Kubernetes TLS Secret stores the certificate and private key.

The NGINX configuration is stored in a Kubernetes ConfigMap.

Apply the HTTPS resources:

```bash
kubectl apply -f k8s/nginx-tls.yaml
```

The TLS Secret and ConfigMap must be created before applying this manifest.

The HTTPS endpoint can be tested locally using:

```bash
kubectl port-forward service/wisecow-https 8443:443
```

Open:

`https://localhost:8443`

**Note:** This project uses a self-signed certificate for local demonstration. Browsers may display a certificate security warning.

### 6. Verification

Check application pods:

```bash
kubectl get pods
```

Check services:

```bash
kubectl get services
```

Check deployment status:

```bash
kubectl rollout status deployment/wisecow
```

### Conclusion

The Wisecow application has been containerized using Docker, deployed on Kubernetes, and integrated with GitHub Actions for automated image building and deployment.

HTTPS communication is configured using NGINX and Kubernetes TLS resources.

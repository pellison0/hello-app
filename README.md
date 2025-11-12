1. Project Overview
This project demonstrates:
- A simple Node.js web application ("Hello, World!")
- Dockerized application
- Deployment to AWS EKS using Terraform
- Horizontal Pod Autoscaling (HPA), Pod Anti-Affinity, and ALB ingress
- CI/CD pipeline via Jenkins that builds Docker image, pushes to ECR, and deploys to EKS

2. Prerequisites
- Ubuntu 20.04+ workstation
- AWS account with IAM user (EKS, ECR, EC2 permissions)
- Docker, kubectl, Helm, Terraform, Jenkins installed
- Git and GitHub access

3. Installation & Terraform
1. Clone the repo:
   git clone git@github.com:<username>/<repo>.git
2. Navigate to terraform folder:
   cd terraform
3. Initialize Terraform:
   terraform init
4. Apply Terraform configuration:
   terraform apply -auto-approve

4. Docker & ECR
1. Build Docker image locally (optional):
   docker build -t hello-app ./app
2. Push image to ECR:
   aws ecr get-login-password --region <region> | docker login --username AWS --password-stdin <account_id>.dkr.ecr.<region>.amazonaws.com
   docker tag hello-app:latest <account_id>.dkr.ecr.<region>.amazonaws.com/hello-app:latest
   docker push <account_id>.dkr.ecr.<region>.amazonaws.com/hello-app:latest

5. Kubernetes Deployment
1. Update kubeconfig:
   aws eks update-kubeconfig --region <region> --name my-eks-cluster
2. Apply manifests:
   kubectl apply -f k8s/deployment.yaml
   kubectl apply -f k8s/service.yaml
   kubectl apply -f k8s/ingress.yaml
   kubectl apply -f k8s/hpa.yaml
3. Verify:
   kubectl get pods
   kubectl get hpa
   kubectl get ingress

6. Jenkins Pipeline
1. Configure Jenkins:
   - AWS credentials
   - GitHub credentials
2. Create a pipeline using Jenkinsfile from this repo
3. Run the pipeline:
   - Builds Docker image
   - Pushes to ECR
   - Deploys to EKS
4. Check ALB URL to access the app

pipeline {
    agent any

    environment {
        AWS_DEFAULT_REGION = 'us-east-1'
        ECR_REPO = '506087226606.dkr.ecr.us-east-1.amazonaws.com/hello-app'
        IMAGE_TAG = "latest"
        KUBECONFIG = "${env.WORKSPACE}/kubeconfig"
    }

    stages {
        stage('Checkout') {
            steps {
                git url: 'git@github.com:your-user/your-repo.git', credentialsId: 'github-ssh'
            }
        }

        stage('Build Docker Image') {
            steps {
                script {
                    sh "docker build -t $ECR_REPO:$IMAGE_TAG ./app"
                }
            }
        }

        stage('Login to ECR') {
            steps {
                script {
                    sh '''
                    aws ecr get-login-password --region $AWS_DEFAULT_REGION | \
                    docker login --username AWS --password-stdin $ECR_REPO
                    '''
                }
            }
        }

        stage('Push Docker Image to ECR') {
            steps {
                sh "docker push $ECR_REPO:$IMAGE_TAG"
            }
        }

        stage('Update Kubeconfig') {
            steps {
                sh "aws eks update-kubeconfig --name my-eks-cluster --region $AWS_DEFAULT_REGION --kubeconfig $KUBECONFIG"
            }
        }

        stage('Deploy to EKS') {
            steps {
                script {
                    sh "kubectl --kubeconfig $KUBECONFIG apply -f k8s/deployment.yaml"
                    sh "kubectl --kubeconfig $KUBECONFIG apply -f k8s/service.yaml"
                    sh "kubectl --kubeconfig $KUBECONFIG apply -f k8s/ingress.yaml"
                    sh "kubectl --kubeconfig $KUBECONFIG apply -f k8s/hpa.yaml"
                }
            }
        }
    }
}

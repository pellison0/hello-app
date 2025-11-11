provider "aws" {
  region = "us-east-1"
}

module "vpc" {
  source               = "./modules/vpc"
  cidr_block           = "10.0.0.0/16"
  public_subnet_cidrs  = ["10.0.1.0/24", "10.0.2.0/24"]
  azs                  = ["us-east-1a", "us-east-1b"]
}

module "eks" {
  source           = "./modules/eks"
  cluster_name     = "my-eks-cluster"
  cluster_role_arn = "arn:aws:iam::506087226606:role/hello-eks-cluster-20251019211619271100000002"
  node_role_arn    = "arn:aws:iam::506087226606:role/hello-eks-node-group-role"
  subnet_ids       = module.vpc.public_subnet_ids
}

module "ecr" {
  source = "./modules/ecr"
  name   = "hello-app"
}



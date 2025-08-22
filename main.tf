provider "aws" {
  region = var.aws_region
}

module "practice_ec2" {
  source         = "./modules/ec2_instance"
  ami_id         = var.ami_id
  instance_type  = var.instance_type
  instance_name  = "practice-instance"
  subnet_id      = module.vpc.subnet_id
}

module "vpc" {
  source      = "./modules/vpc"
  vpc_cidr    = "10.0.0.0/16"
  subnet_cidr = "10.0.1.0/24"
  az          = "us-east-1a"
}

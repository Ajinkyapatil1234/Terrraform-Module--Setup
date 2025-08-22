variable "aws_region" {
  description = "AWS region to deploy resources"
  default     = "us-east-1"
}

variable "ami_id" {
  description = "AMI ID for the EC2 instance"
  default     = "ami-0a7d80731ae1b2435" # Ubuntu 22.04 LTS (Mumbai)
}

variable "instance_type" {
  description = "EC2 instance type"
  default     = "t2.micro"
}


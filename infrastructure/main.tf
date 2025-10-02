# VibeConsole Starter Kit - Terraform Configuration
# Simple infrastructure setup for learning cloud commands

terraform {
  required_version = ">= 1.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

# Configure the AWS Provider (requires AWS credentials)
provider "aws" {
  region = var.aws_region
}

# Variable for AWS region
variable "aws_region" {
  description = "AWS region for resources"
  type        = string
  default     = "us-east-1"
}

# Simple S3 bucket for learning
resource "aws_s3_bucket" "learning_bucket" {
  bucket = "vibeconsole-learning-${var.environment}"

  tags = {
    Name        = "VibeConsole Learning Bucket"
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "dev"
}

# Output the bucket name
output "bucket_name" {
  value       = aws_s3_bucket.learning_bucket.id
  description = "The name of the S3 bucket"
}

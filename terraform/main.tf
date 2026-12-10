terraform {
  required_version = ">= 1.6"
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}
provider "aws" {
  region = var.region
}
variable "region" {
  type = string
  default = "us-west-2"
}
resource "aws_ecr_repository" "app" {
  name = "portfolio-health-service"
  image_tag_mutability = "IMMUTABLE"
  image_scanning_configuration {
    scan_on_push = true
  }
  encryption_configuration {
    encryption_type = "AES256"
  }
}
resource "aws_cloudwatch_log_group" "app" {
  name = "/portfolio/health-service"
  retention_in_days = 7
}
output "repository_url" {
  value = aws_ecr_repository.app.repository_url
}

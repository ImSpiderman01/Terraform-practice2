variable "aws_region" {
  type        = string
  description = "AWS region to deploy into"
  default     = "ap-south-1"
}

variable "aws_profile" {
  type        = string
  description = "The AWS CLI profile to use"
  default     = "tf-practice2"
}

variable "project_name" {
  type        = string
  description = "A short name for tagging and resource naming"
  default     = "tf-aws-practice"
}

variable "tags" {
  type        = map(string)
  description = "Common tags for all resources"
  default = {
    Project     = "tf-aws-practice2"
    Environment = "dev"
    Owner       = "you"
  }
}

variable "db_backend" {
  type        = string
  description = "Choose database backend for later lessons: rds or dynamodb"
  default     = "dynamodb"
  validation {
    condition     = contains(["rds", "dynamodb"], var.db_backend)
    error_message = "db_backend must be 'rds' or 'dynamodb'."
  }
}
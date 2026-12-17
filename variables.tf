variable "aws_region" {
  description = "AWS Region"
  type        = string
  default     = "us-east-2"
}

variable "project_name" {
  description = "Project Name"
  type        = string
}

variable "vpc_cidr" {
  description = "VPC CIDR"
  type        = string
}

variable "public_subnet_cidr" {
  description = "Public Subnet CIDR"
  type        = string
}

variable "private_subnet_cidr" {
  description = "Private Subnet CIDR"
  type        = string
}

variable "availability_zone" {
  description = "Availability Zone"
  type        = string
}

variable "instance_type" {
  description = "EC2 Instance Type"
  type        = string
}

variable "bucket_name" {
  description = "Unique S3 Bucket Name"
  type        = string
}

variable "enable_versioning" {
  description = "Enable S3 Versioning"
  type        = bool
  default     = true
}
variable "logging_bucket_name" {
  description = "Central S3 access logging bucket"
  type        = string
}

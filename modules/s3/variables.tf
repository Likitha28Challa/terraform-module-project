variable "bucket_name" {
  description = "Globally unique S3 bucket name"
  type        = string
}

variable "enable_versioning" {
  description = "Enable S3 bucket versioning"
  type        = bool
  default     = true
}
variable "logging_bucket_name" {
  description = "Destination S3 bucket for access logs"
  type        = string
}

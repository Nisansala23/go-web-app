variable "cluster_name" {
  description = "Name of the EKS cluster"
  type        = string
  default     = "local-cluster"
}

variable "region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "app_image" {
  description = "Docker image for the go-web-app"
  type        = string
  default     = "nisansala23/go-web-app:v1"
}

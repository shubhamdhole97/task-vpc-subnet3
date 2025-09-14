variable "project_id" {
  description = "The GCP project ID"
  type        = string
  default     = "shubham-project-468314"   # ✅ put actual project ID here
}

variable "region" {
  description = "The default region for resources"
  type        = string
  default     = "us-central1"
}

variable "vpc_name" {
  description = "Name of the VPC network"
  type        = string
  default     = "my-vpc"
}

variable "subnets" {
  description = "List of subnets with name, cidr, and region"
  type = list(object({
    name   = string
    cidr   = string
    region = string
  }))

  default = [
    { name = "web-subnet",  cidr = "10.0.1.0/24", region = "us-central1" },
    { name = "auth-subnet", cidr = "10.0.2.0/24", region = "us-central1" },
    { name = "app-subnet",  cidr = "10.0.3.0/24", region = "us-central1" }
  ]
}

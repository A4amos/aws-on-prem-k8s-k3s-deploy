variable "region" {
  description = "The AWS region to deploy resources in"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "The name of the project"
  type        = string
  default     = "my-project"
}
variable "vpc_cidr_block" {
  description = "The CIDR block for the VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_01" {
  description = "The CIDR block for the public subnet in availability zone 0"
  type        = string
  default     = "10.0.0.0/24"
}
variable "public_subnet_02" {
  description = "The CIDR block for the public subnet in availability zone 1"
  type        = string
  default     = "10.0.1.0/24"
}
variable "private_subnet_01" {
  description = "The CIDR block for the private subnet in availability zone 0"
  type        = string
  default     = "10.0.2.0/24"
}
variable "private_subnet_02" {
  description = "The CIDR block for the private subnet in availability zone 1"
  type        = string
  default     = "10.0.3.0/24"
}
variable "instance_type" {
  description = "The EC2 instance type"
  type        = string
  default     = "t2.small"
}
variable "worker_count" {
  description = "The number of worker nodes"
  type        = number
  default     = 2
}

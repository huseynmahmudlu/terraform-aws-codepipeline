variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "eu-north-1"
}

variable "project_name" {
  description = "Resurslarin adlari ucun prefix"
  type        = string
  default     = "lab5"
}

variable "vpc_cidr" {
  description = "VPC CIDR blok"
  type        = string
  default     = "10.0.0.0/16"
}

variable "subnet_cidr" {
  description = "Subnet CIDR blok"
  type        = string
  default     = "10.0.1.0/24"
}

variable "availability_zone" {
  description = "Subnet ucun AZ"
  type        = string
  default     = "eu-north-1a"
}

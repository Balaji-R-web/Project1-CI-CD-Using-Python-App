variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "ap-south-1"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.small"
}

variable "key_name" {
  description = "Existing EC2 key pair name"
  type        = string
}

variable "ami_id" {
  description = "Ubuntu AMI ID for the selected AWS region"
  type        = string
}

variable "my_ip" {
  description = "Your public IP address in CIDR notation"
  type        = string
}

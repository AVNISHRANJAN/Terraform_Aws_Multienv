variable "ami_id" {
  description = "AMI ID used for EC2 instances."
  type        = string
}

variable "allowed_ssh_cidr_blocks" {
  description = "IPv4 CIDR blocks allowed to SSH into EC2 instances."
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "env" {
  description = "Environment name."
  type        = string
}

variable "instance_count" {
  description = "Number of EC2 instances to create."
  type        = number

  validation {
    condition     = var.instance_count >= 0
    error_message = "Instance count must be zero or greater."
  }
}

variable "instance_name" {
  description = "Base name for EC2 instances."
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type."
  type        = string
}

variable "public_key_path" {
  description = "Path to the SSH public key used to create the EC2 key pair."
  type        = string
}

variable "root_volume_size" {
  description = "Root EBS volume size in GiB."
  type        = number

  validation {
    condition     = var.root_volume_size >= 8
    error_message = "Root volume size must be at least 8 GiB."
  }
}

variable "tags" {
  description = "Tags applied to EC2 resources."
  type        = map(string)
  default     = {}
}

variable "common_tags" {
  description = "Common tags applied to all resources"
  type        = map(string)
  default     = {}
}
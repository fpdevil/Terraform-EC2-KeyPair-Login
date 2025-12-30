variable "region" {
  description = "AWS region where the infra needs to be provisioned"
  type        = string
  default     = "us-east-2"
}

variable "ssh_key_name" {
  description = "File name to save your public/private keys"
  type        = string
  default     = "tf_ssh_key"
}

variable "path" {
  description = "Full path to you folder to save public/private keys"
  type        = string
  default     = "./keys"
}

# variable "ami_search_string" {
#   description = "The ubuntu AMI filter string to look for specific release"
#   type        = string
#   default     = "ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"
# }

variable "instance_type" {
  description = "Type of the EC2 Machine to be created"
  type        = string
}

variable "project" {
  default     = "project"
  type        = string
  description = "Name of the project"
}

variable "environment" {
  default     = "poc"
  type        = string
  description = "Name of the environment"
}

variable "owner" {
  default     = "sam"
  type        = string
  description = "Owner of the project"
}

variable "application" {
  default     = "demo-application"
  type        = string
  description = "Application name"
}

variable "username" {
  description = "The default username of the EC2 instance launched"
  type        = string
}

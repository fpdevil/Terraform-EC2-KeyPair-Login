# set the provider
provider "aws" {
  # Configuration options here
  region = var.region

  # default tags to be attached to all resources created by terraform
  default_tags {
    tags = local.common_tags
  }
}

# TLS provider provides utilities for working with TLS keys and Certificates.
provider "tls" {}

# Local provider is used to manage local resources, such as files
provider "local" {}

# DataSource: Get characteristics for a single EC2 Instance Type.
# https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/ec2_instance_type
data "aws_ec2_instance_type" "instance" {
  instance_type = var.instance_type
}

# DataSource: Retrieve the ID of a registered AMI for use in other resources
# Here, we will filter and fetch only the Ubuntu based instance ID's
# https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/ami
data "aws_ami" "ubuntu" {
  most_recent = true

  filter {
    name   = "name"
    values = [local.instance_type]
    # values = [var.ami_search_string]
  }

  filter {
    name   = "architecture"
    values = [local.instance_architecture]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  owners = ["099720109477"] # Canonical Ideentifier
}

# All local variables for usage within the configuration
locals {
  # these set of tags will be attached to all the infrastructure components
  common_tags = {
    Owner       = var.owner
    Project     = var.project
    Environment = var.environment
    Application = var.application
  }

  # use same file name with different extensions for easiness
  public_key_filename  = "${var.path}/${var.ssh_key_name}.pub" # public key
  private_key_filename = "${var.path}/${var.ssh_key_name}.pem" # private key

  # EC2 instance filtering
  instance_architecture = contains(data.aws_ec2_instance_type.instance.supported_architectures, "arm64") ? "arm64" : "x86_64"
  instance_type         = "ubuntu/images/hvm-ssd-gp3/ubuntu-*-*-${local.instance_architecture == "x86_64" ? "amd64" : "arm64"}-server-*"
}

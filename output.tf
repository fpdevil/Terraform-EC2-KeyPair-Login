#
# All the output from the Terraform provisioning
#
output "ami_filter_string" {
  description = "The fully qualified ami string used for filtering AMI"
  value       = data.aws_ami.ubuntu.name
}

output "ami_id" {
  description = "The ami id which is used"
  value       = data.aws_ami.ubuntu.id
}

output "supported_architectures" {
  description = "Supported architectures for EC2 instance to be created"
  value       = data.aws_ec2_instance_type.instance.supported_architectures
}

output "public_ip" {
  description = "Public IP of EC2 instance"
  value       = aws_instance.ec2.public_ip
}

output "public_dns" {
  description = "Public DNS of EC2 instance"
  value       = aws_instance.ec2.public_dns
}

output "key_name" {
  value = aws_key_pair.generated_key.key_name
}

output "public_key_openssh" {
  description = "Public Key Information"
  value       = tls_private_key.generated_private_key.public_key_openssh
}

output "private_key_pem" {
  description = "Private Key Information"
  value       = tls_private_key.generated_private_key.private_key_pem
  sensitive   = true
}

output "public_key_filepath" {
  description = "Public Key file"
  value       = local.public_key_filename
}

output "private_key_filepath" {
  description = "Private Key file"
  value       = local.private_key_filename
}

output "ssh_login" {
  description = "Login to EC2 instance with Private Key"
  value       = format("ssh -i %s %s@%s", local.private_key_filename, var.username, aws_instance.ec2.public_dns)
}

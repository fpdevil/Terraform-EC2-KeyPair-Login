/*
  Creation of the EC2 key pairs for connecting to Amazon EC2 instance
*/

# Resource: Creates a PEM (and OpenSSH) formatted private key
# The public key generated here will be used for the EC2 key pairs
# in the resource section for "aws_key_pair"
# https://registry.terraform.io/providers/hashicorp/tls/latest/docs/resources/private_key
resource "tls_private_key" "generated_private_key" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

# Resource: AWS Public/Private Key pair for SSH access to EC2
# https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/key_pair
resource "aws_key_pair" "generated_key" {
  key_name   = var.ssh_key_name
  public_key = tls_private_key.generated_private_key.public_key_openssh
  # provisioner "local-exec" {
  #   command = <<-EOT
  #     echo '${tls_private_key.generated_private_key.private_key_pem}' > "${var.path}/tf_key_pairs.pem"
  #     chmod 400 "${var.path}/tf_key_pairs.pem"
  #   EOT
  # }
}

# Resource: Generates a local file with the given content
# Here, public key file is created with content from "tls_private_key"
# https://registry.terraform.io/providers/hashicorp/local/latest/docs/resources/file
resource "local_file" "public_key" {
  depends_on      = [tls_private_key.generated_private_key]
  content         = tls_private_key.generated_private_key.public_key_pem
  filename        = local.public_key_filename
  file_permission = "0600"
}

# Resource: Generates a local file with the given sensitive content
# Here, private key file is created with content from "tls_private_key"
# https://registry.terraform.io/providers/hashicorp/local/latest/docs/resources/sensitive_file
resource "local_sensitive_file" "private_key" {
  depends_on      = [tls_private_key.generated_private_key]
  content         = tls_private_key.generated_private_key.private_key_pem
  filename        = local.private_key_filename
  file_permission = "0600"
}

/*
    EC2 instance creation and Security Group configuration
*/

# Resource: Create an EC2 instance
# https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/instance
resource "aws_instance" "ec2" {
  ami                    = data.aws_ami.ubuntu.id
  instance_type          = var.instance_type
  vpc_security_group_ids = [aws_security_group.sg.id]

  key_name = var.ssh_key_name

  tags = {
    Name = "EC2 With SSH Keys"
    Type = "UbuntuLinux"
    Role = "WebServer"
  }

  # connection block allows us to specify OS username as well as how to
  # connect to the created instance
  # Terraform supports two primary connection types for provisioners:
  # SSH for Linux/Unix systems and WinRM for Windows systems
  connection {
    type        = "ssh"                            # connection type
    host        = self.public_ip                   # target IP or hostname
    user        = var.username                     # username for authentication
    private_key = file(local.private_key_filename) # ssh key to connect with
    timeout     = "4m"                             # connection timeout
  }
}

# Resource: Security Grouo for EC2
# https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/security_group
resource "aws_security_group" "sg" {
  name        = "EC2SecurityGroup"
  description = "Security Group configuration for EC2 instance"

  # Will use the default VPC 
  # vpc_id = <vpc id>

  tags = {
    Name = "EC2SecurityGroup"
    Role = "Security Group For EC2 instance"
  }

  # Outbound communication rules
  egress = [
    {
      cidr_blocks      = ["0.0.0.0/0"]
      description      = "Outbound connection from EC2 to everywhere"
      from_port        = 0
      to_port          = 0
      ipv6_cidr_blocks = ["::/0"]
      prefix_list_ids  = []
      protocol         = "-1"
      security_groups  = []
      self             = false
    }
  ]

  # Inbound communication rules
  ingress = [
    {
      cidr_blocks      = ["0.0.0.0/0"]
      description      = "SSH to EC2 Instance from Anywhere"
      from_port        = 22
      to_port          = 22
      ipv6_cidr_blocks = []
      prefix_list_ids  = []
      protocol         = "tcp"
      security_groups  = []
      self             = false
    }
  ]
}

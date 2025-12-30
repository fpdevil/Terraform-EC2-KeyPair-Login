# Terraform SSH Key Authentication
This is a demonstration of `IaC` using `Terraform` for creating infrastructure in `AWS` and logging into the linux instance using `SSH` keys without password.

The repository has following file structure:

```bash
providers.tf        # details of all providers
versions.tf         # versions of providers

main.tf             # configuraton for EC2 and Security Groups
tls-keys.tf         # configuration for TLS key pair creation
locals.tf           # local variables
variables.tf        # all the variables required for terraform
terraform.tfvars    # provide values to input variables
output.tf           # provisioned infrastructure details

keys                # folder where the public/private keys are placed
                    # two files with .pub and .pem extensions will be cerated
                    # under this folder after running
                    # Create the folder if it does not exist
```

Once `Terraform` provisions the infrastrastructure as per the configuration, we can login to the `EC2` instance using the `SSH` private key created and placed locally under the `keys` folder. The *output* from the session provides enough details.

## Input parameters and Workflow commands
The required input parameters as defined in the `variables.tf` should be provided in the appropriate `.tfvars` file.
Here, we are using the `terraform.tfvars` file with the below content:
```bash
region        = "us-west-2"
ssh_key_name  = "ec2_ssh_key"
path          = "keys"
instance_type = "t2.micro"
username      = "ubuntu"
```

The following are the set of commands for provisioning:
```bash
# Workflow Commands

# Required
# Initialize the backend and provider plugins
terraform init

# Optional
# Format the code
terraform fmt

# Optional
# Validate configuration
terraform validate
# This should output something like this if valid
# Success! The configuration is valid.

# Optional
# Dry run to check to be provisioned components
terraform plan

# Optional
# Create a terraform infrastructure dependency graph
terraform graph | dot -Tpng > graph.png

# Required
# Run command to provision the infrastructure
# NOTE: create "keys" folder before running the below
terraform apply --var-file=terraform.tfvars -auto-approve

# Optional
# Check the output
terraform output

# Required
# To destroy the provisioned infrastructure (WARNING: Irrevocable)
terraform destroy -auto-approve
```

If the infrastructure has been succesfully created with `terraform apply`, information similar to the following will be displayed from `output.tf`:
```bash
Apply complete! Resources: 6 added, 0 changed, 0 destroyed.

Outputs:

ami_filter_string = "ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-20251212"
ami_id = "ami-0786adace1541ca80"
key_name = "ec2_ssh_key"
private_key_filepath = "keys/ec2_ssh_key.pem"
private_key_pem = <sensitive>
public_dns = "ec2-35-166-23-131.us-west-2.compute.amazonaws.com"
public_ip = "35.166.23.131"
public_key_filepath = "keys/ec2_ssh_key.pub"
public_key_openssh = <<EOT
ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAACAQDureXBwhH3/spo0+Dsib75fDtQUSM9OT7P32Usc7n0a2+s/CyNxyD2kedyO9lDAK8Vk+TnYmRNq93I4pJq2mZ8lY8LJWFcyukp3qD17aIHgaSZK/O4D04Zo7s54MD3pIjWn74sFD0ixl2W4Emc3MAocyfVuZyIU0NfeUqgiiRFEii7H+Qzpe9GkumWTEPg0GEvX7ScRaO6pTAbh5RB9xDSXOcgCydFaMu4mpEAE7yxXH1fvVOOoRb6elRKkiuPbeSTn6DU7MG6wb2il3Qzhbj9IA/lrPhOtLpCJ7CLQABiJZlDcLxPmHsWufG0qHBFymuvXpOj+0gQKYxrQMO35d/s/2zIoodDXDv+KQyxOYo4B5Wi/Skh4jlUfLpyzR92PRvmxwmL/hbBoqNTBcXV7xslRxLc5pMlUKG71ZohDGZnCjScqSy5QaeLipC+2bJ+C0U7rKnhCr8mCb+57qcZyNN1D+QteefbMBWjxpPu0DieexI4cdZu3XbBVP00Sn/MzqbOfNpEyIsO5p8A2PxkFe64Im6wEF3h3/sFNTzU3DnYEi2hHn5pmfUH/E1OZvYJ7e2gZwoVimxurXA8hh9tEovGGoDGIQc8Zo5IVJjVzGkWQunKf3iRq1KfCQcNqgMHmlYJPyS825txeCoKO7+GTaDcyuzbMuFtXPpFLhTOvwbojw==

EOT
ssh_login = "ssh -i keys/ec2_ssh_key.pem ubuntu@ec2-35-166-23-131.us-west-2.compute.amazonaws.com"
supported_architectures = tolist([
  "i386",
  "x86_64",
])
```


## Connecting to the provisioned instance using SSH key
Once the provisioning has been completed, the `keys` folder should be populated with the below `2` files matching the name as provided in out `terraform.tfvars` file:

```sh
# keys folder

# public key file with .pub extension
ec2_ssh_key.pub

# private key file with .pem extension
ec2_ssh_key.pem
```
From the output, the contents of `public_key_openssh` is what will be present under the `~/.ssh/known_hosts` file under the newly provisioned `EC2` instance.

The `ssh_login` value from output shows how to connect to the provisioned `EC2` instance. We can retrieve the value of the specific parameter as below:
```bash
terraform output -raw ssh_login
# output
# ssh -i keys/ec2_ssh_key.pem ubuntu@ec2-35-166-23-131.us-west-2.compute.amazonaws.com
```

Connecting to the instance
```bash
ssh -i keys/ec2_ssh_key.pem ubuntu@ec2-35-166-23-131.us-west-2.compute.amazonaws.com
The authenticity of host 'ec2-35-166-23-131.us-west-2.compute.amazonaws.com (35.166.23.131)' can't be established.
ED25519 key fingerprint is SHA256:nuMAXBoalkq7ZsRAhcXo99ZEyMx2k47kU115+n/MRiM.
This key is not known by any other names.
Are you sure you want to continue connecting (yes/no/[fingerprint])? yes
Warning: Permanently added 'ec2-35-166-23-131.us-west-2.compute.amazonaws.com' (ED25519) to the list of known hosts.
Welcome to Ubuntu 24.04.3 LTS (GNU/Linux 6.14.0-1018-aws x86_64)

 * Documentation:  https://help.ubuntu.com
 * Management:     https://landscape.canonical.com
 * Support:        https://ubuntu.com/pro

 System information as of Tue Dec 30 17:49:26 UTC 2025

  System load:  0.07              Processes:             111
  Usage of /:   25.9% of 6.71GB   Users logged in:       0
  Memory usage: 21%               IPv4 address for enX0: 172.31.44.62
  Swap usage:   0%

Expanded Security Maintenance for Applications is not enabled.

0 updates can be applied immediately.

Enable ESM Apps to receive additional future security updates.
See https://ubuntu.com/esm or run: sudo pro status


The list of available updates is more than a week old.
To check for new updates run: sudo apt update


The programs included with the Ubuntu system are free software;
the exact distribution terms for each program are described in the
individual files in /usr/share/doc/*/copyright.

Ubuntu comes with ABSOLUTELY NO WARRANTY, to the extent permitted by
applicable law.

To run a command as administrator (user "root"), use "sudo <command>".
See "man sudo_root" for details.

ubuntu@ip-172-31-44-62:~$ uname -a
Linux ip-172-31-44-62 6.14.0-1018-aws #18~24.04.1-Ubuntu SMP Mon Nov 24 19:46:27 UTC 2025 x86_64 x86_64 x86_64 GNU/Linux
ubuntu@ip-172-31-44-62:~$ exit
logout
Connection to ec2-35-166-23-131.us-west-2.compute.amazonaws.com closed.
```

We can destroy the provisioned infrastructure after checking.

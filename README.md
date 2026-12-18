
# Secure AWS Web Server Infrastructure using Terraform

A hands-on AWS Infrastructure as Code (IaC) project that provisions secure AWS networking, IAM access, and an Ubuntu-based Nginx web server using Terraform.

## Project Overview

This project demonstrates how to build AWS infrastructure using Terraform with a focus on network segmentation, controlled access, IAM roles, and automated web server deployment.

## Architecture

- AWS Region: ap-south-1 (Mumbai)
- VPC CIDR: 10.0.0.0/16
- Public Subnet: 10.0.1.0/24
- Private Subnet: 10.0.2.0/24
- Internet Gateway
- Public and Private Route Tables
- Security Group
- IAM Role and Instance Profile
- Ubuntu 24.04 EC2 Instance
- Nginx Web Server

## AWS Services Used

- Amazon VPC
- Amazon EC2
- AWS IAM
- AWS Systems Manager
- Internet Gateway
- Security Groups

## Tools and Technologies

- AWS
- Terraform
- HCL
- Linux (Ubuntu)
- Nginx
- AWS CLI
- Git and GitHub

## Project Structure

```text
Secure-AWS-WebServer-Terraform/
│
├── terraform/
│   ├── provider.tf
│   ├── variables.tf
│   ├── outputs.tf
│   ├── vpc.tf
│   ├── subnet.tf
│   ├── internet-gateway.tf
│   ├── route-table.tf
│   ├── security-groups.tf
│   ├── iam.tf
│   ├── ami.tf
│   ├── ec2.tf
│   └── terraform.tfvars
│
├── scripts/
├── docs/
│   └── architecture.md
│
├── .gitignore
└── README.md
```

## Security Configuration

- HTTP access allowed on port 80.
- SSH access restricted to a trusted public IP.
- IAM Role attached to EC2.
- AmazonSSMManagedInstanceCore policy configured.
- EC2 root EBS volume encrypted.
- Private subnet does not have a direct Internet Gateway route.
- No NAT Gateway configured to avoid recurring charges.

## Deployment Steps

### 1. Clone the Repository

```bash
git clone YOUR_GITHUB_REPOSITORY_URL
cd Secure-AWS-WebServer-Terraform
```

### 2. Configure AWS CLI

```bash
aws configure
```

Configure your AWS credentials and region.

### 3. Configure Terraform Variables

Create `terraform/terraform.tfvars`:

```hcl
my_ip = "YOUR_TRUSTED_PUBLIC_IP/32"
```

Do not commit this file to GitHub.

### 4. Initialize Terraform

```bash
terraform -chdir=terraform init
```

### 5. Validate Configuration

```bash
terraform -chdir=terraform validate
```

### 6. Review Infrastructure Plan

```bash
terraform -chdir=terraform plan
```

### 7. Deploy Infrastructure

```bash
terraform -chdir=terraform apply
```

Review the plan and approve resource creation.

## Verification

The following deployment checks were performed:

- Terraform apply completed successfully.
- AWS infrastructure resources created.
- EC2 instance verified as running.
- SSM session connectivity verified.
- Nginx service verified as active.
- Website successfully accessed through the EC2 public IP.

## Cost Considerations

AWS resources may incur charges, including:

- EC2 instance usage
- EBS storage
- Public IPv4 address usage

No NAT Gateway is deployed in this project.

Destroy resources when they are no longer required, after reviewing the Terraform plan.

## Cleanup

To remove Terraform-managed infrastructure:

```bash
terraform -chdir=terraform plan -destroy
```

Review the destruction plan carefully.

```bash
terraform -chdir=terraform destroy
```

This permanently deletes Terraform-managed infrastructure resources. Back up anything you need before proceeding.

## Learning Outcomes

- AWS VPC and subnet design
- Public and private network segmentation
- Internet Gateway and route table configuration
- Security Group management
- IAM Roles and Instance Profiles
- EC2 provisioning using Terraform
- Nginx installation using user_data
- AWS Systems Manager connectivity
- Terraform state and outputs
## AI-Assisted Development

ChatGPT was used as an AI development assistant during this project.

- Understood AWS and Terraform concepts.
- Troubleshot Terraform configuration errors.
- Learned IAM roles and security configurations.
- Reviewed infrastructure deployment steps.
- Improved project documentation.


## Author

Rajwardhan Bedase

GitHub: https://github.com/rajbedase05

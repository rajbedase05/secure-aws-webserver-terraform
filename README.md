# Secure AWS Web Server Infrastructure using Terraform

A hands-on AWS Infrastructure as Code (IaC) project that provisions secure AWS networking, IAM access, and an Ubuntu-based Nginx web server using Terraform.

## Project Overview

This project demonstrates how to build and manage AWS infrastructure using Terraform, with a focus on network segmentation, controlled access, IAM roles, and automated web server deployment.

The infrastructure is deployed in the AWS Mumbai region (`ap-south-1`).

## Architecture

### AWS Infrastructure Details

- **AWS Region:** ap-south-1 (Mumbai)
- **VPC CIDR:** 10.0.0.0/16
- **Public Subnet:** 10.0.1.0/24 (ap-south-1a)
- **Private Subnet:** 10.0.2.0/24 (ap-south-1b)
- **Internet Gateway:** Provides internet connectivity to the public subnet.
- **Route Tables:** Separate public and private route tables.
- **Security Group:** Controlled HTTP and SSH access.
- **IAM Role:** EC2 role with Systems Manager permissions.
- **EC2 Instance:** Ubuntu 24.04, t3.micro.
- **Web Server:** Nginx.

### AWS Architecture Diagram

```mermaid
flowchart TB
    User["User / Web Browser"]
    Internet["Internet"]

    subgraph AWS["AWS Cloud - ap-south-1 (Mumbai)"]
        subgraph VPC["VPC - 10.0.0.0/16"]
            IGW["Internet Gateway"]

            subgraph Public["Public Subnet - 10.0.1.0/24"]
                SG["Security Group<br/>HTTP 80<br/>SSH 22 - Trusted IP"]
                EC2["EC2 Instance<br/>Ubuntu 24.04<br/>t3.micro"]
                Nginx["Nginx Web Server"]
                IAM["IAM Role<br/>AmazonSSMManagedInstanceCore"]
            end

            subgraph Private["Private Subnet - 10.0.2.0/24"]
                PrivateNote["Private Subnet<br/>No Direct Internet Gateway Route<br/>No NAT Gateway"]
            end
        end

        SSM["AWS Systems Manager"]
    end

    User --> Internet
    Internet --> IGW
    IGW --> SG
    SG --> EC2
    EC2 --> Nginx
    EC2 -.-> IAM
    EC2 -.-> SSM
```

**Architecture explanation:**

- Users access the Nginx website through the internet using HTTP.
- The Internet Gateway provides internet connectivity to the public subnet.
- The Security Group allows HTTP traffic on port 80 and restricts SSH access to a trusted IP address.
- The EC2 instance runs Ubuntu 24.04 and hosts the Nginx web server.
- An IAM Role enables secure Systems Manager connectivity without requiring SSH for normal administration.
- The private subnet is configured without a direct internet route.
- No NAT Gateway is deployed to avoid additional recurring costs.

## AWS Services Used

- Amazon VPC
- Amazon EC2
- AWS IAM
- AWS Systems Manager (SSM)
- Internet Gateway
- Security Groups
- Amazon EBS

## Tools and Technologies

- AWS
- Terraform
- HCL
- Linux (Ubuntu)
- Nginx
- AWS CLI
- Git and GitHub
- ChatGPT (AI-assisted development)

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
│   └── .terraform.lock.hcl
│
├── scripts/
│
├── docs/
│   └── architecture.md
│
├── .gitignore
└── README.md
```

**Note:** `terraform.tfvars`, Terraform state files, and the `.terraform/` directory are excluded from Git using `.gitignore`.

## Security Configuration

- HTTP access allowed on port 80.
- SSH access restricted to a trusted public IP.
- IAM Role attached to the EC2 instance.
- AmazonSSMManagedInstanceCore policy configured.
- EC2 root EBS volume encrypted.
- Private subnet does not have a direct Internet Gateway route.
- No NAT Gateway configured to avoid recurring charges.
- AWS credentials are configured locally and are not stored in the repository.

## Deployment Steps

### 1. Clone the Repository

```bash
git clone https://github.com/rajbedase05/secure-aws-webserver-terraform.git
cd secure-aws-webserver-terraform
```

### 2. Configure AWS CLI

```bash
aws configure
```

Configure your AWS credentials and region.

Region:

```text
ap-south-1
```

### 3. Configure Terraform Variables

Create the file:

`terraform/terraform.tfvars`

Add your trusted public IP:

```hcl
my_ip = "YOUR_TRUSTED_PUBLIC_IP/32"
```

**Important:** Do not commit `terraform.tfvars` or AWS credentials to GitHub.

### 4. Initialize Terraform

```bash
terraform -chdir=terraform init
```

### 5. Format Terraform Configuration

```bash
terraform -chdir=terraform fmt -recursive
```

### 6. Validate Configuration

```bash
terraform -chdir=terraform validate
```

### 7. Review Infrastructure Plan

```bash
terraform -chdir=terraform plan
```

### 8. Deploy Infrastructure

```bash
terraform -chdir=terraform apply
```

Review the infrastructure plan and approve resource creation.

## Verification

The following deployment checks were performed:

- Terraform apply completed successfully.
- AWS infrastructure resources created successfully.
- EC2 instance verified as running.
- SSM session connectivity verified.
- Nginx service verified as active.
- Website successfully accessed through the EC2 public IP.
- Terraform configuration formatting and validation completed successfully.

## Cost Considerations

AWS resources may incur charges, including:

- EC2 instance usage.
- EBS storage.
- Public IPv4 address usage.

No NAT Gateway is deployed in this project.

**Important:** Check current AWS pricing and Free Tier eligibility before deployment. Stop or destroy resources when they are no longer required, keeping in mind that stopping an EC2 instance does not eliminate every associated charge.

## Cleanup

To review the infrastructure destruction plan:

```bash
terraform -chdir=terraform plan -destroy
```

After carefully reviewing the plan, remove the Terraform-managed infrastructure:

```bash
terraform -chdir=terraform destroy
```

This permanently deletes Terraform-managed infrastructure resources. Back up any required data before proceeding.

## Learning Outcomes

Through this project, I gained practical experience in:

- AWS VPC and subnet design.
- Public and private network segmentation.
- Internet Gateway and route table configuration.
- Security Group management.
- IAM Roles and Instance Profiles.
- EC2 provisioning using Terraform.
- Nginx installation using EC2 user data.
- AWS Systems Manager connectivity.
- Terraform state management and outputs.
- Infrastructure as Code (IaC) concepts.
- AI-assisted troubleshooting and documentation.

## AI-Assisted Development

ChatGPT was used as an AI development assistant during this project.

- Used AI assistance to understand AWS and Terraform concepts.
- Troubleshot Terraform configuration errors.
- Learned IAM roles and security configurations.
- Reviewed infrastructure deployment steps.
- Improved project documentation and technical explanations.

**Note:** Infrastructure provisioning, Terraform execution, and AWS resource verification were performed by the developer. AI was used as a learning, troubleshooting, and development assistant.
## Deployment Status

The infrastructure was successfully deployed and tested on AWS.

- EC2 instance launched successfully.
- Nginx web server verified as active.
- AWS Systems Manager connectivity tested.
- Website accessed successfully through the EC2 public IP.

After successful testing, AWS resources were destroyed
to avoid unnecessary cloud charges.

The complete Terraform source code and documentation
are available in this repository.
## Author

**Rajwardhan Bedase**

- GitHub: [github.com/rajbedase05](https://github.com/rajbedase05)
- Project Repository: [Secure AWS Web Server Terraform](https://github.com/rajbedase05/secure-aws-webserver-terraform)

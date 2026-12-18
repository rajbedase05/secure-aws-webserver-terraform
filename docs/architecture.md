
# Secure AWS Web Server Infrastructure using Terraform

## 1. Project Overview

This project demonstrates how to provision a secure and scalable AWS network infrastructure using Terraform.

The infrastructure includes an AWS VPC, public and private subnets, Internet Gateway, route tables, security groups, IAM roles, and an EC2 web server.

An Nginx web server is automatically installed on the EC2 instance using Terraform user data.

## 2. AWS Environment

- Cloud Provider: Amazon Web Services (AWS)
- Region: ap-south-1 (Mumbai)
- Infrastructure as Code: Terraform
- Operating System: Ubuntu 24.04
- Web Server: Nginx
- EC2 Instance Type: t3.micro

## 3. Network Architecture

### VPC
- CIDR Block: 10.0.0.0/16
- Name: Secure-AWS-VPC

### Public Subnet
- CIDR: 10.0.1.0/24
- Availability Zone: ap-south-1a
- Public IP assignment enabled

### Private Subnet
- CIDR: 10.0.2.0/24
- Availability Zone: ap-south-1b

### Internet Gateway
- Provides internet connectivity to resources using the public route table.

### Route Tables
- Public route table: Default route 0.0.0.0/0 through Internet Gateway.
- Private route table: No direct internet route.
- NAT Gateway: Not configured to avoid recurring costs.

## 4. Security Configuration

### Security Group
- HTTP (Port 80): Allowed from 0.0.0.0/0.
- SSH (Port 22): Restricted to the configured trusted public IP.
- Outbound traffic: Allowed.

### IAM Role
- IAM Role: Secure-AWS-EC2-Role
- Instance Profile: Secure-AWS-EC2-Profile
- Attached Policy: AmazonSSMManagedInstanceCore

The IAM role allows the EC2 instance to communicate with AWS Systems Manager.

## 5. EC2 Web Server

- Instance Name: Secure-AWS-Web-Server
- Operating System: Ubuntu 24.04
- Instance Type: t3.micro
- Root Volume: 8 GB gp3
- Root Volume Encryption: Enabled
- Web Server: Nginx

Nginx is installed and started automatically through Terraform user_data.

## 6. Website Deployment

The EC2 user_data script performs the following tasks:

1. Updates Ubuntu packages.
2. Installs Nginx.
3. Enables Nginx at system startup.
4. Starts the Nginx service.
5. Creates the website index.html file.

## 7. Terraform Resources

- AWS VPC
- Public and Private Subnets
- Internet Gateway
- Public and Private Route Tables
- Route Table Associations
- Security Group
- IAM Role
- IAM Role Policy Attachment
- IAM Instance Profile
- EC2 Instance

Ubuntu AMI is selected dynamically using a Terraform data source.

## 8. Verification

The following checks were performed:

- Terraform initialization and validation.
- Terraform apply completed successfully.
- AWS resources tracked in Terraform state.
- EC2 instance status verified as running.
- Systems Manager session established.
- Nginx service verified as active.
- Website successfully opened in a browser.

## 9. Cost Considerations

- No NAT Gateway is configured.
- EC2 running hours, EBS storage, and public IPv4 usage may incur charges.
- Resources should be stopped or destroyed when no longer required.

## 10. Conclusion

This project demonstrates practical knowledge of AWS networking, IAM, EC2, Linux, Nginx, Systems Manager, and Infrastructure as Code using Terraform.

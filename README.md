# AWS Infrastructure Provisioning Using Terraform Modules

## Project Overview

This project demonstrates AWS infrastructure provisioning
using reusable Terraform modules and Infrastructure as Code.

## Technologies Used

- Terraform
- AWS VPC
- AWS EC2
- AWS S3
- AWS CLI
- Linux
- Nginx
- Git and GitHub

## Architecture

```mermaid
flowchart TD
    TF[Terraform Root Module]
    TF --> VPC[VPC Module]
    TF --> EC2[EC2 Module]
    TF --> S3[S3 Module]
    TF --> S3B[S3 Module - Second Bucket]
    VPC -->|VPC ID and Subnet ID| EC2
    EC2 --> WEB[Nginx Web Server]
    S3 --> B1[Primary Bucket]
    S3B --> B2[Second Bucket]
```

## Modules

### VPC
- VPC
- Public and private subnets
- Internet Gateway
- Public route table

### EC2
- Ubuntu EC2 instance
- Security group
- Nginx installation using user data
- Encrypted EBS volume

### S3
- Private S3 buckets
- Versioning
- Encryption
- Public access blocking

## Deployment Steps

1. Configure authorized AWS credentials using
   the terraform AWS profile.
2. Copy terraform.tfvars.example to terraform.tfvars.
3. Update the S3 bucket name.
4. Run terraform init.
5. Run terraform fmt -recursive.
6. Run terraform validate.
7. Run terraform plan.
8. Run terraform apply.
9. Run terraform output to check deployment details.

## Project Results

- Initial deployment created 12 managed resources.
- Second deployment added 4 managed resources.
- Successfully verified the Nginx website.
- Verified S3 object versioning.
- Demonstrated S3 module reusability.

## Cleanup

Empty both project S3 buckets, including all object
versions and delete markers.

Review terraform plan -destroy and then run
terraform destroy when no longer needed.

## Security

AWS credentials and Terraform state files are not
committed to this repository.

HTTP access is intended for this training demonstration.
The second S3 bucket does not configure replication.
## Security Hardening

SonarCloud identified three security findings in the
original Terraform project.

The following improvements were implemented in the code:

- Disabled public IP assignment for EC2.
- Moved EC2 to a private subnet.
- Restricted inbound HTTP traffic to the VPC CIDR.
- Added a NAT Gateway for outbound connectivity.
- Configured S3 server access logging.
- Enforced HTTPS-only access to S3 buckets.

These changes are maintained separately from the
original hands-on implementation.

The hardened design requires an existing S3 log delivery
bucket in the same AWS account and region, with the
appropriate log delivery permissions.

The website is now internal-only. NAT Gateway charges
apply if this configuration is deployed.

The hardened configuration has not been deployed or tested.

## Author

Likitha Challa

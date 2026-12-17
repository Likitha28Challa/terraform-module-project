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

## Author

Likitha Challa

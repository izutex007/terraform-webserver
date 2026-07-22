# HUG Lagos/Ibadan Terraform Challenge – Week One

## Project Overview

This project was completed as part of the **HUG Lagos/Ibadan Terraform Challenge – Week One**.

The objective was to provision a basic web server on **Amazon Web Services (AWS)** using **Terraform** while applying Infrastructure as Code (IaC) principles.

The deployed infrastructure includes a custom Virtual Private Cloud (VPC), networking components, a security group, and an EC2 instance configured automatically with Nginx using a boot script (`user_data`).

---

## Project Objectives

* Provision AWS infrastructure using Terraform
* Create a custom VPC and networking resources
* Deploy an EC2 instance in a public subnet
* Configure the instance automatically using `user_data`
* Install and configure Nginx
* Serve a custom HTML page

---

## Architecture

```text
                    Internet
                        │
                Internet Gateway
                        │
                 Route Table
             (0.0.0.0/0 → IGW)
                        │
                Public Subnet
                        │
               Security Group
             SSH (22) | HTTP (80)
                        │
                  EC2 Instance
                  Amazon Linux
                        │
                     Nginx
                        │
             Custom HTML Web Page
```

---

## Infrastructure Provisioned

The following AWS resources are provisioned using Terraform:

* Custom VPC
* Public Subnet
* Internet Gateway
* Route Table
* Route Table Association
* Security Group

  * SSH (Port 22)
  * HTTP (Port 80)
* Amazon EC2 Instance
* User Data Script for automatic server configuration

---

## Project Structure

```text
terraform-webserver/
├── README.md
├── versions.tf
├── provider.tf
├── variables.tf
├── outputs.tf
├── networking.tf
├── security.tf
├── compute.tf
├── userdata.sh
├── terraform.tfvars
└── .gitignore
```

> If your project currently uses `main.tf`, update this section to match your actual repository structure or refactor the files before publishing.

---

## Technologies Used

* Terraform
* Amazon Web Services (AWS)
* Amazon EC2
* Amazon VPC
* Internet Gateway
* Route Tables
* Security Groups
* Amazon Linux 2023
* Nginx
* Git
* GitHub
* Linux

---

## Prerequisites

Before deploying this project, ensure you have:

* An AWS Account
* AWS CLI installed and configured
* Terraform installed
* Git installed

Verify your installations:

```bash
terraform -version
aws --version
git --version
```

---

## Deployment Steps

### 1. Clone the Repository

```bash
git clone https://github.com/<your-github-username>/terraform-webserver.git

cd terraform-webserver
```

---

### 2. Initialize Terraform

```bash
terraform init
```

---

### 3. Validate the Configuration

```bash
terraform validate
```

---

### 4. Review the Execution Plan

```bash
terraform plan
```

---

### 5. Deploy the Infrastructure

```bash
terraform apply
```

Type:

```text
yes
```

when prompted.

---

### 6. View Outputs

```bash
terraform output
```

Terraform will display the EC2 public IP address and website URL.

---

## Verification

After deployment:

1. Open the website URL in your browser.
2. Verify that the custom web page loads successfully.
3. Confirm the EC2 instance is running in the AWS Console.
4. Verify that Nginx is installed and serving the custom HTML page.

---

## Destroying the Infrastructure

To avoid unnecessary AWS charges, destroy all resources when finished:

```bash
terraform destroy
```

Type:

```text
yes
```

when prompted.

---

## Screenshots

Include the following screenshots in your repository:

* Home page served by Nginx
* AWS EC2 Console showing the running instance
* (Optional) AWS VPC resources
* (Optional) Terraform apply output

---

## Learning Outcomes

Through this project, I gained practical experience with:

* Infrastructure as Code (IaC)
* Terraform resource management
* AWS networking fundamentals
* EC2 provisioning
* Security Groups
* Route Tables and Internet Gateways
* Terraform variables and outputs
* Automated server provisioning using `user_data`

---

## Author

**Izuchukwu Paschal Ugwu**

Terraform Challenge Participant

HUG Lagos/Ibadan

---

## License

This project was created for learning purposes as part of the **HUG Lagos/Ibadan Terraform Challenge**.

One final suggestion: after you upload your screenshots, add them under the **Screenshots** section using Markdown image links. Repositories with visuals are easier for reviewers and recruiters to evaluate.

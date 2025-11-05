# Multi-Region EC2 Instance Deployment with Terraform

## Project Overview

This Terraform project automates the deployment of EC2 instances across multiple AWS regions.  
It allows configuring instance types, AMIs, counts, and regions through variables, demonstrating **multi-region provisioning** and **Infrastructure as Code (IaC)** best practices.

**Author:** Owolabi Agbabiaka

---

## Project Structure

The project is organized into the following Terraform files for better maintainability:

| File Name          | Purpose                                                                       |
| ------------------ | ----------------------------------------------------------------------------- |
| `main.tf`          | Defines EC2 instance resources for both regions                               |
| `provider.tf`      | Configures AWS providers with aliases for multi-region support                |
| `terraform.tfvars` | Stores variable values to customize deployment                                |
| `variable.tf`      | Declares input variables for instance types, AMIs, counts, names, and regions |
| `output.tf`        | Defines output values such as public IPs and regions used                     |

---

## Features

- Deploy EC2 instances in multiple AWS regions.
- Variable-driven configuration for instance types, AMIs, and counts.
- Multi-region support via provider aliasing.
- Outputs public IPs and regions used.
- Consistent naming conventions for easy identification.

---

## Prerequisites

- Terraform >= 1.0
- AWS CLI configured with valid credentials
- Access to AWS regions specified in variables
- Basic knowledge of Terraform and AWS EC2

---

## Variables

The project uses the following input variables:

| Variable Name            | Description                                       |
| ------------------------ | ------------------------------------------------- |
| `instance_type_example1` | Instance type for first region (e.g., `t2.micro`) |
| `instance_type_example2` | Instance type for second region                   |
| `ami_example1`           | AMI ID for instances in first region              |
| `ami_example2`           | AMI ID for instances in second region             |
| `ExampleInstance1_value` | Base name for first set of instances              |
| `ExampleInstance2_value` | Base name for second set of instances             |
| `region_value1`          | AWS region for first set of instances             |
| `region_value2`          | AWS region for second set of instances            |
| `count_region1`          | Number of instances in first region               |
| `count_region2`          | Number of instances in second region              |

---

## Deployment Procedure

1. **Clone the repository** (or navigate to the project directory).

2. **Update `terraform.tfvars` file**:

   - Open `terraform.tfvars` and modify variable values to match your desired configuration, such as instance types, AMIs, counts, instance names, and regions.
   - This allows you to customize the deployment without passing variables in the command line.

3. **Initialize Terraform**:
   ```bash
   terraform init
   ```
4. **Preview changes with Terraform Plan:**:
   ```bash
   terraform plan
   ```
   - Shows what Terraform will create, update, or destroy before applying changes.
   - Review the output carefully to ensure it matches your expectations.
5. **Apply the Terraform configuration:**
   ```bash
   terraform apply
   ```
   - Terraform will automatically use values from terraform.tfvars
   - Confirm the proposed changes by typing yes.
   - EC2 instances will be created in the specified regions with the configured instance types and AMIs.
6. **Cleanup / Destroy resources:**
   ```bash
   terraform destroy
   ```

- Terraform will automatically use values from terraform.tfvars to locate resources.
- Confirm by typing yes to remove all EC2 instances created by this project.

---

**Outputs**
| Output Name | Description |
| --------------------- | ----------------------------------------------------- |
| `public_ips_example1` | Public IP addresses of instances in the first region |
| `public_ips_example2` | Public IP addresses of instances in the second region |
| `regions_used` | List of AWS regions used for deployment |

**Notes**

- Ensure AWS credentials are configured via aws configure or environment variables.
- Provider aliasing ensures resources are deployed in the correct region.
- Adjust counts, AMIs, and instance types based on your requirements and AWS limits.

**Author**
Owolabi Agbabiaka
Cloud Engineering & DevOps Enthusiast

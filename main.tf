
# --------------------------
# RESOURCES
# Title: Multi-Region EC2 Instance Creation
# Author: Owolabi Agbabiaka
# Description:Create multiple EC2 instances in different regions
# using variable inputs for instance types, AMIs, and region values.
# Example: Create 3 instances in region_value1 and 2 instances in region_value2
# with specified instance types and AMIs.
# Input Variables:
# - instance_type_example1: Instance type for first set of instances
# - instance_type_example2: Instance type for second set of instances   
# - ami_example1: AMI ID for first set of instances
# - ami_example2: AMI ID for second set of instances
# - ExampleInstance1_value: Base name for first set of instances
# - ExampleInstance2_value: Base name for second set of instances
# - region_value1: AWS region for first set of instances
# - region_value2: AWS region for second set of instances
# Output: EC2 instances created in specified regions with given configurations.
# Usage:
# terraform apply -var 'instance_type_example1=t2.micro' -var 'instance_type
# --------------------------


resource "aws_instance" "example1" {
  ami           = var.ami_example1 # Amazon Linux 2 AMI
  instance_type = var.instance_type_example1 # t2.micro
  provider      = aws.region_value1
  count         = var.count_region1 # Number of instances to create in region_value1
  tags = {
    Name = "${var.ExampleInstance1_value}-${count.index + 1}"
  }
}

resource "aws_instance" "example2" {
  ami           = var.ami_example2 # Amazon Linux 2 AMI
  count         = var.count_region2 # Number of instances to create in region_value2
  instance_type = var.instance_type_example2 # t2.micro
  provider      = aws.region_value2
  tags = {
    Name = "${var.ExampleInstance2_value}-${count.index + 1}"
  }
}

# --------------------------
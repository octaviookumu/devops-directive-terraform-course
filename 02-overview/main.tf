terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 3.0"
    }
  }
}

provider "aws" {
  region = "eu-north-1"
}

# Queries AWS SSM parameter store for the official, latest Ubuntu 20.04 LTS ID in eu-north-1
data "aws_ssm_parameter" "ubuntu_ami" {
  name = "/aws/service/canonical/ubuntu/server/20.04/stable/current/amd64/hvm/ebs-gp2/ami-id"
}

# Ubuntu 20.04 LTS // eu-north-1. the Amazon Machine Image containing the full set of information required to create an EC2 virtual machine instance
resource "aws_instance" "example" {
  ami           = data.aws_ssm_parameter.ubuntu_ami.value
  instance_type = "t3.micro"
}

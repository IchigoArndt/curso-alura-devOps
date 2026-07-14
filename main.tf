terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.92"
    }
  }

  required_version = ">= 1.2"
}

provider "aws" {
  region = "us-west-2"
}

resource "aws_instance" "app_server" {
  ami           = "ami-02167eae61967e403"
  instance_type = "t3.micro"
  key_name = "iac-alura"
  tags = {
    Name = "Primeira instancia"
  }
}

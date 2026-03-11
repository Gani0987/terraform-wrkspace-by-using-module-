provider "aws" {
  region = "us-east-1"
}

variable "ami" {
    description = "this is ami id for instance creation"
}

variable "instance_type" {
  description = "this is instance type for instance creation"
}


resource "aws_instance" "example" {
  ami = var.ami
  instance_type = var.instance_type
}
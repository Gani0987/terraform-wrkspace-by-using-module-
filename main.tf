provider "aws" {
  region = "us-east-1"
}

variable "ami" {
  description = "value"
}

variable "instance_type" {
  description = "value"
  type = map(string)

  default = {
    "dev" = "t2.micro"
    "stage" = "t2.nano"
    "prod" = "t2.small"
  }
}

module "ec2_instances" {
 source = "./module/ec2-instance"
 ami = var.ami
 instance_type = lookup(var.instance_type, terraform.workspace, "t3.micro")
}

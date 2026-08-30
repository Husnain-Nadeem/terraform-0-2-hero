provider "aws" {
  region = "us-east-1"
}
variable "ami" {
  description = "The AMI to use for the instance"
 
}
variable "instance_type" {
  description = "The type of instance to create"
  type = map(string)
  defauilt = {
    "dev"= "t3.micro"
    "stage" = "t3.small"
    "prod" = "t3.medium"

  }
}

module "ec2_instance" {
  source = "./module/ec2-instance"
  ami = var.ami
  instance_type = var.instance_type
}
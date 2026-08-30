variable "aws_ami" {
  description = "The AMI ID to use for the instance"
  type        = string
  default     = "ami-0b6d9d3d33ba97d99"
}

variable "aws_instance_type" {
  description = "The instance type to use for the instance"
  type        = string
  default     = "t3.micro"

}

provider "aws" {
  region = "us-east-1"
}

resource "aws_instance" "example" {
  ami           = var.aws_ami
  instance_type = var.aws_instance_type
}

output "public_ip" {
  value = aws_instance.example.public_ip
}

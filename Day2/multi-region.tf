provider "aws" {
    alias = "us-east-1"
    region = "us-east-1"
  
}
provider "aws" {
    alias = "us-west-2"
    region = "us-west-2"
}
resource aws_instance "example" {
    provider = aws.us-east-1
    ami = "ami-0b6d9d3d33ba97d99"
    instance_type = "t3.micro"
}
resource aws_instance "example" {
    provider = aws.us-west-2
    ami = "ami-0b6d9d3d33ba97d99"
    instance_type = "t3.micro"
}
provider "aws" {
  
  region = "us-east-1"
}
resource "aws_instance" "example" {
  ami           = "ami-0b6d9d3d33ba97d99" # replace this
  instance_type = "t3.micro"

}
resource "aws_s3_bucket" "example" {
  bucket = "my-terraform-bucket-husnain-2026"
  region = "us-east-1"
}
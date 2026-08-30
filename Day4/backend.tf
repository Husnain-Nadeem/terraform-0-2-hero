terraform {
  backend "s3" {
    bucket = "my-terraform-bucket-husnain-2026"
    key    = "path/terraform.tfstate"
    region = "us-east-1"
  }
}

terraform {
  backend "s3" {
    bucket         = "srikanth1221-s3-demo-xyz" # change this
    key            = "sree/terraform.tfstate"
    region         = "us-east-1"
    encrypt        = true
    dynamodb_table = "terraform-lock"
  }
}
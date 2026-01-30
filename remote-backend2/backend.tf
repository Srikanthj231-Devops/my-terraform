terraform {
  backend "s3" {
    bucket         = "srikanthj231-1234-abcd-xyz"
    key            = "terraform/terraform.tfstate"
    region         = "ap-south-1"
    dynamodb_table = "terraform-lock"
  }
}
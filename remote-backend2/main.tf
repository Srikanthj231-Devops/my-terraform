resource "aws_instance" "main" {
    ami = "ami-0ff5003538b60d5ec"
    instance_type = "t2.micro"
}

resource "aws_s3_bucket" "my_s3" {
    bucket = "srikanthj231-1234-abcd-xyz"
}

resource "aws_s3_bucket_versioning" "my_s3_versioning" {
  bucket = aws_s3_bucket.my_s3.id

  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_dynamodb_table" "terraform_lock" {
  name         = "terraform-lock"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "LockID"

  attribute {
    name = "LockID"
    type = "S"
  }
}
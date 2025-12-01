terraform {
    required_providers {
      aws = {
        source = "hashicorp/aws"
        version = "~> 5.0"
      }
    }
}

provider "aws" {
  region = "us-east-1"

  # Provide mock credentials. 
  # These are required for the provider to "sign" requests, even locally.
  access_key                  = "test"
  secret_key                  = "test"

  skip_credentials_validation = true
  skip_metadata_api_check = true
  skip_requesting_account_id = false


  # Force path style for S3 (essential for localhost)
  s3_use_path_style = true


  endpoints {
    ec2        = "http://localhost:4566"
    s3         = "http://localhost:4566"
    s3control  = "http://localhost:4566"
    iam        = "http://localhost:4566"
    sts        = "http://localhost:4566"
    dynamodb   = "http://localhost:4566"
    // need to do for each service used on the LOCALSTACK
  }
}


resource "aws_s3_bucket" "demo" {
  bucket = "localstack-demo-bucket"
}

resource "aws_s3_object" "sample_file" {
  bucket = aws_s3_bucket.demo.id
  key = "my-first-file.txt"
  source = "hello.txt"
}

resource "aws_dynamodb_table" "users" {
  name           = "UsersTable"
  billing_mode   = "PAY_PER_REQUEST"
  hash_key       = "UserId"

  attribute {
    name = "UserId"
    type = "S" # 'S' stands for String
  }
}
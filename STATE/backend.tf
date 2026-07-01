terraform {
  backend "s3" {
    bucket    = "my-terraform-state-bucket"
    key       = "dev/terraform.tfstate"
    region    = "us-east-1"

    endpoints = {
      s3       = "http://s3.localhost.localstack.cloud:4566"
      dynamodb = "http://localhost:4566"
    }

    use_lockfile                = true
    encrypt                     = true

    access_key                  = "test"
    secret_key                  = "test"

    skip_credentials_validation = true
    skip_metadata_api_check     = true
    skip_requesting_account_id  = true
  }
}

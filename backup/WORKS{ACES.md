terraform workspace show


terraform workspace list


terraform workspace new dev
terraform workspace new prod


terraform workspace select dev (switch)


resource "aws_s3_bucket" "example" {
  bucket = "my-bucket-${terraform.workspace}"
}
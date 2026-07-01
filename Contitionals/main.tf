resource "aws_instance" "my_instance" {
  ami = var.ami_id

  instance_type = var.environment == "prod" ? "t3.large" : "t3.nano"
}
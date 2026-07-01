terraform workspace show


terraform workspace list


terraform workspace new dev
terraform workspace new prod


terraform workspace select dev (switch)


resource "aws_s3_bucket" "example" {
  bucket = "my-bucket-${terraform.workspace}"
}



🧠 Terraform Workspaces ≠ Git branches

Let’s clear it cleanly.

📌 What Terraform workspaces actually do

Terraform workspaces give you:

👉 Separate state files, not separate code, not separate infrastructure boundaries.

Example:

terraform workspace new dev
terraform workspace new prod

Internally Terraform stores:

dev  → terraform.tfstate (dev)
prod → terraform.tfstate (prod)

So isolation is only at the state level.

⚠️ What workspaces do NOT do

Workspaces do NOT:

❌ isolate resources automatically
❌ prevent accidental overlap in naming
❌ enforce environment separation
❌ change your Terraform code logic

If your code is the same:

resource "aws_instance" "app" {
  name = "my-server"
}

Both dev and prod can still try to create:

same resource → conflict or overwrite risk
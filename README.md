# Terraform

Terraform is a resource provisioner
contains .tf files

eg.
    <block> <parameters> {
        // arguments
    }




### Provider(aws)_Resource_type(instance)
resource aws_instance myinstance{
    instance_type=t2.micro
}

1. What is a resource?
Think of Terraform as a construction manager.
2. aws_instance
This tells Terraform what to create.
3. myinstance
This is just Terraform's local name.


## Basic Commands
1. terraform init 
2. terraform validate
3. terraform plan
4. terraform apply  --auto-approve (no yes prompt)




5. terraform refresh (pulls state)




 docker run -d -p 127.0.0.1:4566:4566    -p 127.0.0.1:4510-4559:4510-4559   -p 127.0.0.1:443:443  -e LOCALSTACK_AUTH_TOKEN=ls-gEMu9125-JUma-veja-lisI-fILIceJec6   -v /var/run/docker.sock:/var/run/docker.sock   localstack/localstack-pro










## Create a File

    resource local_file myfile{
        filename="automate.txt"
        content="Soumya loves DevOps"
    }
   
    terraform apply


## S3 bucket using terraform 
-- >> READMES3.md








 depends_on is also used



 What does terraform refresh do?
Many people think it means:
"Look at my infrastructure and rebuild the state."
It does not.
It only updates resources that are already recorded in the state.



rm terraform.tfstate
Lesson: The infrastructure still exists, but Terraform forgot about it.


Current state:
EC2
Security Group
S3

Backup:
EC2
Security Group
The backup is one version behind.

user_data = file("") # give shell script to instances

terraform state list
terraform state rm <id>


State locking is one of the most important concepts in Terraform because it prevents multiple people from modifying the same infrastructure simultaneously



aws --endpoint-url=http://localhost:4566 s3api create-bucket \
  --bucket my-terraform-state-bucket \
  --region ap-south-1 \
  --create-bucket-configuration LocationConstraint=ap-south-1
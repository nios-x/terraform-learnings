variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.nano"
}


variable "ami_id" {
  description = "AMI ID"
  default    = "ami-df5de72bdb3b"
  type        = string
}
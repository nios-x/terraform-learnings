variable "instances" {
  type = map(object({
    instance_type = string
    ami        = string
  }))
}


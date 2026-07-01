output ec2_public_ip {
    value = [for instance in aws_instance.my_instance : instance.public_ip]
    // Single instance - value = aws_instance.my_ec2.public_ip
}
resource "aws_key_pair" "mykey" {
  key_name   = "terra_keyec2-${terraform.workspace}"
  public_key = file("id_rsa.pub")
}

resource "aws_default_vpc" "default_vpc" {
}

resource "aws_security_group" "my_sc_grp" {
  name        = "allow_tls-${terraform.workspace}"
  description = "Allow SSH and HTTP inbound traffic"
  vpc_id      = aws_default_vpc.default_vpc.id

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "my_sc_grp"
  }
}

resource "aws_instance" "my_instance" {
  for_each = var.instances
  ami                    = each.value.ami # Replace with your AMI ID
  instance_type          = each.value.instance_type
  key_name               = aws_key_pair.mykey.key_name
  vpc_security_group_ids = [aws_security_group.my_sc_grp.id]
 
  tags = {
    Name = "MyInstance"
  }
}

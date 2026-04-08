provider "aws" {
  region = "ap-south-1"
}

resource "aws_instance" "practice_instance" {
    ami = "ami-019715e0d74f695be"
    instance_type = "t3.micro"
    key_name = "aws76"
    vpc_security_group_ids = ["sg-056eb3f7430b9d27a"] 

    tags = {
        Name = "my_instance"
        env = "dev"
    }
    # heredoc
    user_data = <<EOF
    #!/bin/bash
    apt update -y
    apt install httpd -y
    systemctl enable httpd
    systemctl start httpd
    EOF
}

data "aws_vpc" "my-vpc" {
    default = true 
}

resource "aws_security_group" "my-sg" {
    name        = "my-sg"
    description = "new-sg"
    vpc_id      = data.aws_vpc.my-vpc.id

    ingress {
        cidr_blocks = ["0.0.0.0/0"]
        from_port = 80
        to_port = 80
        protocol = "tcp"
    }
    ingress {
        cidr_blocks = ["0.0.0.0/0"]
        from_port   = 8080
        to_port     = 8080  
        protocol    = "tcp"
    }

    ingress {
        cidr_blocks = ["0.0.0.0/0"]
        from_port   = 22
        to_port     = 22    
        protocol    = "tcp"
    }

    egress {
        cidr_blocks = ["0.0.0.0/0"]
        from_port   = 0
        to_port     = 0
        protocol    = "-1"
    }

}
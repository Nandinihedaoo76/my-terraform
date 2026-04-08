provider "aws" {
        region = "ap-south-1"
}

resource "aws_instance" "my_instance" {
    ami = "ami-019715e0d74f695be"
    instance_type = "t3.micro"
    key_name = "aws76"
    vpc_security_group_ids = ["sg-056eb3f7430b9d27a"] 
    tags = {
        Name = "my_instance"
        env = "dev"
    }
}
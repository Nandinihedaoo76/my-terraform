provider "aws" {
     region = "ap-south-1"
}

resource "aws_launch_template" "home_lt" {
    name = "home_lt"
    image_id = "ami-019715e0d74f695be"
    instance_type = "t3.micro"
    key_name = "aws76"
    vpc_security_group_ids = ["sg-056eb3f7430b9d27a"]
    tags = {
        env = "dev"
    }
    user_data = base64encode(<<-EOF
    #!/bin/bash
    apt update -y
    apt install apache2 -y
    systemctl enable apache2
    systemctl start apache2
    echo "<h1> HELLO WORLD </h1>" > /var/www/html/index.html
    EOF
    )
  
}


resource "aws_launch_template" "mobile_lt" {
    name = "mobile_lt"
    image_id = "ami-019715e0d74f695be"
    instance_type = "t3.micro"
    key_name = "aws76"
    vpc_security_group_ids = ["sg-056eb3f7430b9d27a"]
    tags = {
        env = "dev"
    }
    user_data = base64encode(<<EOF
    #!/bin/bash
    apt update -y
    apt install apache2 -y
    systemctl enable apache2
    systemctl start apache2
    echo "<h1> This is mobile page </h1>" > /var/www/html/mobile/index.html
    EOF
    )
    
}


resource "aws_launch_template" "laptop_lt" {
    name = "laptop_lt"
    image_id = "ami-019715e0d74f695be"
    instance_type = "t3.micro"
    key_name = "aws76"
    vpc_security_group_ids = ["sg-056eb3f7430b9d27a"]
    tags = {
        env = "dev"
    }
    user_data = base64encode(<<EOF
    #!/bin/bash
    apt update -y
    apt install apache2 -y
    systemctl enable apache2
    systemctl start apache2
    echo "<h1> SALE SALE SALE in Laptop </h1>" > /var/www/html/laptop/index.html
    EOF
    )
  
}
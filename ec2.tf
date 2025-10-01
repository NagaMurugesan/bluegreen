data "aws_ami" "amazon_linux" {
  most_recent = true
  owners      = ["amazon"]
  filter {
    name   = "name"
    values = ["amzn2-ami-hvm-*-x86_64-gp2"]
  }
}

# simple user-data that creates a page indicating color and starts a web server
locals {
  user_data_blue = <<-EOF
            #!/bin/bash
            yum update -y
            yum install -y httpd
            echo "<h1>BLUE instance</h1><p>ENV: BLUE</p>" > /var/www/html/index.html
            systemctl enable httpd
            systemctl start httpd
            EOF

  user_data_green = <<-EOF
            #!/bin/bash
            yum update -y
            yum install -y httpd
            echo "<h1>GREEN instance</h1><p>ENV: GREEN</p>" > /var/www/html/index.html
            systemctl enable httpd
            systemctl start httpd
            EOF
}

resource "aws_instance" "blue" {
  ami                    = data.aws_ami.amazon_linux.id
  instance_type          = var.instance_type
  subnet_id              = aws_subnet.public.id
  vpc_security_group_ids = [aws_security_group.ec2_sg.id]
  key_name               = var.key_name != "" ? var.key_name : null
  user_data              = local.user_data_blue
  tags = { Name = "blue-instance" }
}

resource "aws_instance" "green" {
  ami                    = data.aws_ami.amazon_linux.id
  instance_type          = var.instance_type
  subnet_id              = aws_subnet.public.id
  vpc_security_group_ids = [aws_security_group.ec2_sg.id]
  key_name               = var.key_name != "" ? var.key_name : null
  user_data              = local.user_data_green
  tags = { Name = "green-instance" }
}

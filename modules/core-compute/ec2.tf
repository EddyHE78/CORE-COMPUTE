data "aws_ami" "amazon_linux_2023" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-*-kernel-6.12-x86_64"]
  }
}




resource "aws_instance" "ec2" {
  ami                         = data.aws_ami.amazon_linux_2023.id
  instance_type               = "t3.micro"
  subnet_id                   = aws_subnet.subnet_public_a.id
  associate_public_ip_address = true
  vpc_security_group_ids      = [aws_security_group.sg_ssh.id]


  key_name = aws_key_pair.ehe_key_pair.key_name

  user_data = <<-EOF
              #!/bin/bash
              yum update -y
              yum install -y httpd
              systemctl start httpd
              systemctl enable httpd
              echo "<h1>Hello from FAIRPHONE $(hostname -f)</h1>" > /var/www/html/index.html
              EOF

  tags = {
    Name = var.name_ec2
  }
  

}
#####
#SSH#
######

resource "tls_private_key" "ehe_key_pair" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

resource "aws_key_pair" "ehe_key_pair" {
  key_name   = "linux-key-pair"
  public_key = tls_private_key.ehe_key_pair.public_key_openssh
}


resource "local_file" "ssh_key" {
  filename        = "${aws_key_pair.ehe_key_pair.key_name}.pem"
  content         = tls_private_key.ehe_key_pair.private_key_pem
  file_permission = "0600"
}




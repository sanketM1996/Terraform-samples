data "aws_ami" "ubuntu" {
  most_recent = true

  owners = ["099720109477"] # Canonical

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }
}

resource "aws_instance" "devops_servers" {
  count         = 3
  ami           = data.aws_ami.ubuntu.id
  instance_type ="m7i-flex.large"
  subnet_id     = values(aws_subnet.public)[count.index].id

  key_name               = "linux-key"
  vpc_security_group_ids = [aws_security_group.devops_sg.id]

  associate_public_ip_address = true

  user_data = file("${path.module}/scripts/${count.index}.sh")

  tags = {
    Name = "${var.environment_name}-server-${count.index}"
  }
}
data "aws_ami" "ubuntu" {
  most_recent = true

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  owners = ["099720109477"] # Canonical
}

resource "aws_instance" "EC2_instance" {
  ami                    = data.aws_ami.ubuntu.id
  instance_type          = var.instance_type
  subnet_id              = aws_subnet.public_subnet_01.id
  key_name               = aws_key_pair.ec2-key.id
  vpc_security_group_ids = [aws_security_group.ec2_sg.id]
  root_block_device {
    volume_type = "gp3"
    volume_size = 8
    encrypted   = true
  }
  metadata_options {
    http_tokens = "required"
  }
  associate_public_ip_address = true
  tags = {
    Name = "${var.project_name}-k3s-master"
  }
  
  # SSH setting used by provisioner to connect to the EC2 instance
  connection {
    type        = "ssh"
    user        = "ubuntu"
    host        = aws_instance.EC2_instance.public_ip
    private_key = tls_private_key.ssh_key.private_key_pem
  }
  provisioner "remote-exec" {
    inline = [
      "cloud-init status --wait",
      "sudo DEBIAN_FRONTEND=noninteractive NEEDRESTART_MODE=l apt-get update -y",
      "sudo DEBIAN_FRONTEND=noninteractive NEEDRESTART_MODE=l apt-get upgrade -y -o Dpkg::Options::=--force-confold",
      "sudo DEBIAN_FRONTEND=noninteractive NEEDRESTART_MODE=l apt-get install -y unzip",
      "curl -sfL https://get.k3s.io | INSTALL_K3S_EXEC='server --tls-san ${aws_instance.EC2_instance.public_ip} --node-external-ip ${aws_instance.EC2_instance.private_ip}' sh -",
      "sudo cp /var/lib/rancher/k3s/server/node-token /tmp/node-token",
      "sudo chmod 644 /tmp/node-token",
      "sudo cp /etc/rancher/k3s/k3s.yaml /tmp/kconfig.yaml",
      "sudo chmod 644 /tmp/kconfig.yaml"
    ]
  }
  provisioner "local-exec" {
    command = "scp -i ${path.module}/${var.project_name}-private_key.pem -o StrictHostKeyChecking=no ubuntu@${aws_instance.EC2_instance.public_ip}:/tmp/kconfig.yaml ${path.module}/kconfig.yaml"
  }
  provisioner "local-exec" {
    command = "scp -i ${path.module}/${var.project_name}-private_key.pem -o StrictHostKeyChecking=no ubuntu@${aws_instance.EC2_instance.public_ip}:/tmp/node-token ${path.module}/node-token"
  }
  provisioner "local-exec" {
    command = "sed -i 's/127.0.0.1/${aws_instance.EC2_instance.public_ip}/g' '${path.module}/kconfig.yaml'"
  }
}
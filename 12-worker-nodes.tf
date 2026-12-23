locals {
  worker_subnets = [
    aws_subnet.public_subnet_01.id,
    aws_subnet.public_subnet_02.id
  ]
}

resource "aws_instance" "worker_nodes" {
  count                  = var.worker_count
  ami                    = data.aws_ami.ubuntu.id
  instance_type          = var.instance_type
  subnet_id              = local.worker_subnets[count.index % length(local.worker_subnets)]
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
  depends_on                  = [aws_instance.EC2_instance]
  tags = {
    Name = "${var.project_name}-worker-node-${count.index + 1}"
  }
  connection {
    type        = "ssh"
    user        = "ubuntu"
    host        = self.public_ip
    private_key = tls_private_key.ssh_key.private_key_pem
  }
  provisioner "file" {
    source      = "${path.module}/node-token"
    destination = "/tmp/node-token"
  }
  provisioner "remote-exec" {
    inline = [
      "cloud-init status --wait",
      "sudo DEBIAN_FRONTEND=noninteractive NEEDRESTART_MODE=l apt-get update -y",
      "sudo DEBIAN_FRONTEND=noninteractive NEEDRESTART_MODE=l apt-get upgrade -y -o Dpkg::Options::=--force-confold",
      "sudo DEBIAN_FRONTEND=noninteractive NEEDRESTART_MODE=l apt-get install -y unzip",
      "curl -sfL https://get.k3s.io | K3S_URL=https://${aws_instance.EC2_instance.public_ip}:6443 K3S_TOKEN=$(cat /tmp/node-token) INSTALL_K3S_EXEC='agent --node-external-ip=${self.public_ip}' sh -"
    ]
  }
}

resource "tls_private_key" "ssh_key" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

resource "aws_key_pair" "ec2-key" {
  key_name   = "${var.project_name}-keypair"
  public_key = tls_private_key.ssh_key.public_key_openssh
}

resource "local_file" "ec2_private_key" {
  content         = tls_private_key.ssh_key.private_key_pem
  filename        = "${path.module}/${var.project_name}-private_key.pem"
  file_permission = "0600"
}
#tfsec:ignore:aws-ec2-require-vpc-flow-logs-for-all-vpcs Lab environment, CloudWatch cost not justified
resource "aws_vpc" "vpc" {
  cidr_block           = var.vpc_cidr_block
  instance_tenancy     = "default"
  enable_dns_hostnames = true
  enable_dns_support   = true

  tags = {
    Name = "${var.project_name}-vpc"
  }
}

resource "aws_nat_gateway" "natgw" {
  vpc_id            = aws_vpc.vpc.id
  availability_mode = "regional"
  depends_on        = [aws_internet_gateway.igw]
  tags = {
    Name = "${var.project_name}-natgw"
  }
}

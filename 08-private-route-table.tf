resource "aws_route_table" "private_route_table" {
  vpc_id = aws_vpc.vpc.id
  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.natgw.id
  }
  depends_on = [aws_nat_gateway.natgw, aws_internet_gateway.igw]
  tags = {
    Name = "${var.project_name}-private-route-table"
  }
}

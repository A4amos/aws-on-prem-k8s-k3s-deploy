resource "aws_subnet" "private_subnet_01" {
  vpc_id                  = aws_vpc.vpc.id
  cidr_block              = var.private_subnet_01
  availability_zone       = data.aws_availability_zones.availability_zone.names[0]
  map_public_ip_on_launch = false

  tags = {
    Name = "${var.project_name}-private-subnet-01"
  }
}

# private subnet 01 association with private route table
resource "aws_route_table_association" "private_subnet_01_route_table_association" {
  subnet_id      = aws_subnet.private_subnet_01.id
  route_table_id = aws_route_table.private_route_table.id
}

resource "aws_subnet" "private_subnet_02" {
  vpc_id                  = aws_vpc.vpc.id
  cidr_block              = var.private_subnet_02
  availability_zone       = data.aws_availability_zones.availability_zone.names[1]
  map_public_ip_on_launch = false

  tags = {
    Name = "${var.project_name}-private-subnet-02"
  }
}

# private subnet 02 association with private route table
resource "aws_route_table_association" "private_subnet_02_route_table_association" {
  subnet_id      = aws_subnet.private_subnet_02.id
  route_table_id = aws_route_table.private_route_table.id
}
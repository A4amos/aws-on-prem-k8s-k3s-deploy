resource "aws_subnet" "public_subnet_01" {
  vpc_id                  = aws_vpc.vpc.id
  cidr_block              = var.public_subnet_01
  availability_zone       = data.aws_availability_zones.availability_zone.names[0]
  map_public_ip_on_launch = true

  tags = {
    Name = "${var.project_name}-public-subnet-01"
  }
}

# public subnet 01 association with main route table
resource "aws_route_table_association" "public_subnet_01_route_table_association" {
  subnet_id      = aws_subnet.public_subnet_01.id
  route_table_id = data.aws_route_table.main_route_table.id
}

resource "aws_subnet" "public_subnet_02" {
  vpc_id                  = aws_vpc.vpc.id
  cidr_block              = var.public_subnet_02
  availability_zone       = data.aws_availability_zones.availability_zone.names[1]
  map_public_ip_on_launch = true

  tags = {
    Name = "${var.project_name}-public-subnet-02"
  }
}

# public subnet 02 association with main route table
resource "aws_route_table_association" "public_subnet_02_route_table_association" {
  subnet_id      = aws_subnet.public_subnet_02.id
  route_table_id = data.aws_route_table.main_route_table.id
}
data "aws_route_table" "main_route_table" {
  vpc_id = aws_vpc.vpc.id

  filter {
    name   = "association.main"
    values = ["true"]
  }
}

resource "aws_default_route_table" "public_route_table" {
  default_route_table_id = data.aws_route_table.main_route_table.id
  tags = {
    Name = "${var.project_name}-main-public-route-table"
  }
} 
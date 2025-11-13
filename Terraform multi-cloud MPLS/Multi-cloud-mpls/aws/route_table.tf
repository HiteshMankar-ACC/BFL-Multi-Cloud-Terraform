resource "aws_route_table" "rt" {
  vpc_id = aws_vpc.this.id
  tags   = { Name = "${var.name}-rt" }
}

resource "aws_route_table_association" "rta" {
  subnet_id      = aws_subnet.public.id
  route_table_id = aws_route_table.rt.id
}
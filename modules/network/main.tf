resource "aws_vpc" "this" {
  # TODO: Configure VPC using var.vpc_cidr with DNS support and DNS hostnames enabled (see Section 4.2)
}

resource "aws_internet_gateway" "this" {
  # TODO: Attach Internet Gateway to aws_vpc.this (see Section 4.2)
}

resource "aws_subnet" "public" {
  count = length(var.public_subnet_cidrs)

  # TODO: Configure public subnets across var.azs with map_public_ip_on_launch = true (see Section 4.2)
}

resource "aws_subnet" "private" {
  count = length(var.private_subnet_cidrs)

  # TODO: Configure private app subnets across var.azs (see Section 4.2)
}

resource "aws_subnet" "data" {
  count = length(var.data_subnet_cidrs)

  # TODO: Configure isolated data subnets across var.azs (see Section 4.2)
}

resource "aws_eip" "nat" {
  # TODO: Allocate Elastic IP (domain = "vpc") for NAT Gateway (see Section 4.2)
}

resource "aws_nat_gateway" "this" {
  # TODO: Place NAT Gateway in public_subnet[0] with aws_eip.nat and depends_on IGW (see Section 4.2)
}

resource "aws_route_table" "public" {
  # TODO: Route 0.0.0.0/0 -> Internet Gateway (see Section 4.2)
}

resource "aws_route_table" "private" {
  # TODO: Route 0.0.0.0/0 -> NAT Gateway (see Section 4.2)
}

resource "aws_route_table" "data" {
  # TODO: Isolated route table (local routes only, no internet route) (see Section 4.2)
}

resource "aws_route_table_association" "public" {
  count = length(aws_subnet.public)

  # TODO: Associate public subnets with aws_route_table.public (see Section 4.2)
}

resource "aws_route_table_association" "private" {
  count = length(aws_subnet.private)

  # TODO: Associate private subnets with aws_route_table.private (see Section 4.2)
}

resource "aws_route_table_association" "data" {
  count = length(aws_subnet.data)

  # TODO: Associate data subnets with aws_route_table.data (see Section 4.2)
}

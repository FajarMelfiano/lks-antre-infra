resource "aws_vpc" "this" {
  # TODO: Configure VPC (cidr_block = var.vpc_cidr, enable_dns_support = true, enable_dns_hostnames = true) (see Section 4.2)

  tags = { Name = "${var.prefix}-vpc" }
}

resource "aws_internet_gateway" "this" {
  # TODO: Attach Internet Gateway to aws_vpc.this.id (see Section 4.2)

  tags = { Name = "${var.prefix}-igw" }
}

resource "aws_subnet" "public_1" {
  # TODO: Configure public subnet 1 (vpc_id, cidr_block = var.public_subnet_cidrs[0],
  #       availability_zone = var.azs[0], map_public_ip_on_launch = true) (see Section 4.2)

  tags = { Name = "${var.prefix}-public-subnet-1", Tier = "public" }
}

resource "aws_subnet" "public_2" {
  # TODO: Configure public subnet 2 (vpc_id, cidr_block = var.public_subnet_cidrs[1],
  #       availability_zone = var.azs[1], map_public_ip_on_launch = true) (see Section 4.2)

  tags = { Name = "${var.prefix}-public-subnet-2", Tier = "public" }
}

resource "aws_subnet" "private_1" {
  # TODO: Configure private subnet 1 (vpc_id, cidr_block = var.private_subnet_cidrs[0],
  #       availability_zone = var.azs[0]) (see Section 4.2)

  tags = { Name = "${var.prefix}-private-subnet-1", Tier = "private" }
}

resource "aws_subnet" "private_2" {
  # TODO: Configure private subnet 2 (vpc_id, cidr_block = var.private_subnet_cidrs[1],
  #       availability_zone = var.azs[1]) (see Section 4.2)

  tags = { Name = "${var.prefix}-private-subnet-2", Tier = "private" }
}

resource "aws_subnet" "data_1" {
  # TODO: Configure isolated data subnet 1 (vpc_id, cidr_block = var.data_subnet_cidrs[0],
  #       availability_zone = var.azs[0]) (see Section 4.2)

  tags = { Name = "${var.prefix}-data-subnet-1", Tier = "data" }
}

resource "aws_subnet" "data_2" {
  # TODO: Configure isolated data subnet 2 (vpc_id, cidr_block = var.data_subnet_cidrs[1],
  #       availability_zone = var.azs[1]) (see Section 4.2)

  tags = { Name = "${var.prefix}-data-subnet-2", Tier = "data" }
}

resource "aws_eip" "nat" {
  # TODO: Allocate Elastic IP (domain = "vpc") for NAT Gateway (see Section 4.2)

  tags = { Name = "${var.prefix}-nat-eip" }
}

resource "aws_nat_gateway" "this" {
  # TODO: Place NAT Gateway in aws_subnet.public_1.id with allocation_id = aws_eip.nat.id
  #       and depends_on = [aws_internet_gateway.this] (see Section 4.2)

  tags = { Name = "${var.prefix}-nat" }
}

resource "aws_route_table" "public" {
  # TODO: Configure public route table (vpc_id, route 0.0.0.0/0 -> aws_internet_gateway.this.id) (see Section 4.2)

  tags = { Name = "${var.prefix}-public-rt" }
}

resource "aws_route_table" "private" {
  # TODO: Configure private route table (vpc_id, route 0.0.0.0/0 -> aws_nat_gateway.this.id) (see Section 4.2)

  tags = { Name = "${var.prefix}-private-rt" }
}

# Data tier: no route to the internet at all (isolated subnets)
resource "aws_route_table" "data" {
  # TODO: Configure isolated data route table (vpc_id, local routes only) (see Section 4.2)

  tags = { Name = "${var.prefix}-data-rt" }
}

resource "aws_route_table_association" "public_1" {
  # TODO: Associate aws_subnet.public_1.id with aws_route_table.public.id (see Section 4.2)
}

resource "aws_route_table_association" "public_2" {
  # TODO: Associate aws_subnet.public_2.id with aws_route_table.public.id (see Section 4.2)
}

resource "aws_route_table_association" "private_1" {
  # TODO: Associate aws_subnet.private_1.id with aws_route_table.private.id (see Section 4.2)
}

resource "aws_route_table_association" "private_2" {
  # TODO: Associate aws_subnet.private_2.id with aws_route_table.private.id (see Section 4.2)
}

resource "aws_route_table_association" "data_1" {
  # TODO: Associate aws_subnet.data_1.id with aws_route_table.data.id (see Section 4.2)
}

resource "aws_route_table_association" "data_2" {
  # TODO: Associate aws_subnet.data_2.id with aws_route_table.data.id (see Section 4.2)
}

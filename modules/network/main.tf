resource "aws_vpc" "this" {
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true # TODO: verify DNS support & hostnames per Section 4.2
  enable_dns_hostnames = true
  tags                 = { Name = "${var.prefix}-vpc" }
}

resource "aws_internet_gateway" "this" {
  vpc_id = aws_vpc.this.id
  tags   = { Name = "${var.prefix}-igw" }
}

resource "aws_subnet" "public_1" {
  vpc_id                  = aws_vpc.this.id
  cidr_block              = var.public_subnet_cidrs[0] # TODO: verify CIDR & AZ in Section 4.2
  availability_zone       = var.azs[0]
  map_public_ip_on_launch = true
  tags                    = { Name = "${var.prefix}-public-subnet-1", Tier = "public" }
}

resource "aws_subnet" "public_2" {
  vpc_id                  = aws_vpc.this.id
  cidr_block              = var.public_subnet_cidrs[1]
  availability_zone       = var.azs[1]
  map_public_ip_on_launch = true
  tags                    = { Name = "${var.prefix}-public-subnet-2", Tier = "public" }
}

resource "aws_subnet" "private_1" {
  vpc_id            = aws_vpc.this.id
  cidr_block        = var.private_subnet_cidrs[0] # TODO: verify CIDR & AZ in Section 4.2
  availability_zone = var.azs[0]
  tags              = { Name = "${var.prefix}-private-subnet-1", Tier = "private" }
}

resource "aws_subnet" "private_2" {
  vpc_id            = aws_vpc.this.id
  cidr_block        = var.private_subnet_cidrs[1]
  availability_zone = var.azs[1]
  tags              = { Name = "${var.prefix}-private-subnet-2", Tier = "private" }
}

resource "aws_subnet" "data_1" {
  vpc_id            = aws_vpc.this.id
  cidr_block        = var.data_subnet_cidrs[0] # TODO: verify CIDR & AZ in Section 4.2
  availability_zone = var.azs[0]
  tags              = { Name = "${var.prefix}-data-subnet-1", Tier = "data" }
}

resource "aws_subnet" "data_2" {
  vpc_id            = aws_vpc.this.id
  cidr_block        = var.data_subnet_cidrs[1]
  availability_zone = var.azs[1]
  tags              = { Name = "${var.prefix}-data-subnet-2", Tier = "data" }
}

resource "aws_eip" "nat" {
  domain = "vpc"
  tags   = { Name = "${var.prefix}-nat-eip" }
}

resource "aws_nat_gateway" "this" {
  allocation_id = aws_eip.nat.id
  subnet_id     = aws_subnet.public_1.id # TODO: ensure NAT Gateway is placed in public subnet 1
  tags          = { Name = "${var.prefix}-nat" }
  depends_on    = [aws_internet_gateway.this]
}

resource "aws_route_table" "public" {
  vpc_id = aws_vpc.this.id
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.this.id
  }
  tags = { Name = "${var.prefix}-public-rt" }
}

resource "aws_route_table" "private" {
  vpc_id = aws_vpc.this.id
  # TODO: Add default route 0.0.0.0/0 -> nat_gateway_id = aws_nat_gateway.this.id (see Section 4.2)
  tags = { Name = "${var.prefix}-private-rt" }
}

# Data tier: no route to the internet at all (isolated subnets)
resource "aws_route_table" "data" {
  vpc_id = aws_vpc.this.id
  tags   = { Name = "${var.prefix}-data-rt" }
}

resource "aws_route_table_association" "public_1" {
  subnet_id      = aws_subnet.public_1.id
  route_table_id = aws_route_table.public.id
}

resource "aws_route_table_association" "public_2" {
  subnet_id      = aws_subnet.public_2.id
  route_table_id = aws_route_table.public.id
}

resource "aws_route_table_association" "private_1" {
  subnet_id      = aws_subnet.private_1.id
  route_table_id = aws_route_table.private.id
}

resource "aws_route_table_association" "private_2" {
  subnet_id      = aws_subnet.private_2.id
  route_table_id = aws_route_table.private.id
}

resource "aws_route_table_association" "data_1" {
  subnet_id      = aws_subnet.data_1.id
  route_table_id = aws_route_table.data.id # TODO: verify data subnets use isolated data route table
}

resource "aws_route_table_association" "data_2" {
  subnet_id      = aws_subnet.data_2.id
  route_table_id = aws_route_table.data.id
}

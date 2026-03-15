# Public Subnet
resource "aws_subnet" "public_1a" {
  vpc_id                  = aws_vpc.this.id
  cidr_block              = "10.0.1.0/24"
  availability_zone       = var.az_1a
  map_public_ip_on_launch = true

  tags = {
    Name = "${var.name_prefix}-public-1a"
  }
}

resource "aws_subnet" "public_1c" {
  vpc_id                  = aws_vpc.this.id
  cidr_block              = "10.0.101.0/24"
  availability_zone       = var.az_1c
  map_public_ip_on_launch = true
  tags = {
    Name = "${var.name_prefix}-public-1c"
  }
}

# Private Subnet
resource "aws_subnet" "private_1a" {
  vpc_id                  = aws_vpc.this.id
  cidr_block              = "10.0.2.0/24"
  availability_zone       = var.az_1a
  map_public_ip_on_launch = false

  tags = {
    Name = "${var.name_prefix}-private-1a"
  }
}

resource "aws_subnet" "private_1c" {
  vpc_id                  = aws_vpc.this.id
  cidr_block              = "10.0.102.0/24"
  availability_zone       = var.az_1c
  map_public_ip_on_launch = false

  tags = {
    Name = "${var.name_prefix}-private-1c"
  }
}

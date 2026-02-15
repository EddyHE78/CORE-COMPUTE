

########
#Public#
#########


resource "aws_route_table" "route_public" {
  vpc_id = aws_vpc.vpc-5SRCJ.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id
  }

  tags = {

    Name = var.name_route_public
  }

}


resource "aws_route_table_association" "public_subnets_a" {
  subnet_id      = aws_subnet.subnet_public_a.id
  route_table_id = aws_route_table.route_public.id
}

resource "aws_route_table_association" "public_subnets_b" {
  subnet_id      = aws_subnet.subnet_public_b.id
  route_table_id = aws_route_table.route_public.id
}


resource "aws_route_table_association" "public_subnets_c" {
  subnet_id      = aws_subnet.subnet_public_c.id
  route_table_id = aws_route_table.route_public.id
}

#########
#PRIVATE#
#########

resource "aws_route_table" "route_private" {
  vpc_id = aws_vpc.vpc-5SRCJ.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_nat_gateway.nat.id
  }

  tags = {

    Name = var.name_route_private
  }

}


resource "aws_route_table_association" "private_route_a" {
  subnet_id      = aws_subnet.subnet_private_a.id
  route_table_id = aws_route_table.route_private.id
}

resource "aws_route_table_association" "private_route_b" {
  subnet_id      = aws_subnet.subnet_private_b.id
  route_table_id = aws_route_table.route_private.id
}


resource "aws_route_table_association" "private_route_c" {
  subnet_id      = aws_subnet.subnet_private_c.id
  route_table_id = aws_route_table.route_private.id
}


#################
#internet_gateway#
#################


resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.vpc-5SRCJ.id

  tags = {
    Name = var.name_igw
  }
}

#####
#NAT#
#####

resource "aws_eip" "nat_eip" {
  domain = "vpc"
}

resource "aws_nat_gateway" "nat" {
  allocation_id = aws_eip.nat_eip.id
  subnet_id     = aws_subnet.subnet_public_a.id

  depends_on = [aws_internet_gateway.igw]

  tags = {
    Name = var.name_eip
  }
}


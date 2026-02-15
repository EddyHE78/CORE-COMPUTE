########################
#####subnetprivate########
########################


#DATA = list zones
data "aws_availability_zones" "az-checker" {
  state = "available"
}



resource "aws_subnet" "subnet_private_a" {
  vpc_id            = aws_vpc.vpc-5SRCJ.id
  cidr_block        = var.cidr_subnetprivate_a #"10.0.1.0/24"
  availability_zone = data.aws_availability_zones.az-checker.names[0]
  tags = {
    Name = var.name_subnetprivate_a#"private_a"
  }
}


resource "aws_subnet" "subnet_private_b" {
  vpc_id            = aws_vpc.vpc-5SRCJ.id
  cidr_block        = var.cidr_subnetprivate_b #"10.0.10.0/24"
  availability_zone = data.aws_availability_zones.az-checker.names[1]

  tags = {
    Name = var.name_subnetprivate_b #"private_b"
  }
}

resource "aws_subnet" "subnet_private_c" {
  vpc_id            = aws_vpc.vpc-5SRCJ.id
  cidr_block        = var.cidr_subnetprivate_c #"10.0.20.0/24"
  availability_zone = data.aws_availability_zones.az-checker.names[2]
  tags = {
    Name = var.name_subnetprivate_c #"private_c"
  }
}

###############
#SUBNETPublic#
###############

resource "aws_subnet" "subnet_public_a" {
  vpc_id            = aws_vpc.vpc-5SRCJ.id
  cidr_block        = var.cidr_subnetpublic_a
  availability_zone = data.aws_availability_zones.az-checker.names[0]

  tags = {
    Name = var.name_subnetpublic_a
  }
}


resource "aws_subnet" "subnet_public_b" {
  vpc_id            = aws_vpc.vpc-5SRCJ.id
  cidr_block        = var.cidr_subnetpublic_b
  availability_zone = data.aws_availability_zones.az-checker.names[1]

  tags = {
    Name = var.name_subnetpublic_b
  }
}

resource "aws_subnet" "subnet_public_c" {
  vpc_id            = aws_vpc.vpc-5SRCJ.id
  cidr_block        = var.cidr_subnetpublic_c
  availability_zone = data.aws_availability_zones.az-checker.names[2]
  tags = {
    Name = var.name_subnetpublic_c
  }
}
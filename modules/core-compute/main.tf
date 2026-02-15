###########################
##########VPC#########
###########################
resource "aws_vpc" "vpc-5SRCJ" {
  cidr_block = var.cidr_vpc

  tags = {
    Name =  var.name_vpc

  }
}





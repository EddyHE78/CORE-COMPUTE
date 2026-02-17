#DATA = list zones
data "aws_availability_zones" "az-checker" {
  state = "available"
}


data "aws_ami" "amazon_linux_2023" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-*-kernel-6.12-x86_64"]
  }
}

data "aws_regions" "available" {
  all_regions = false 
}
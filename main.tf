module "core-compute" {
  source   = "./modules/core-compute"
  cidr_vpc = var.cidr_vpc
  name_vpc = var.name_vpc


  name_subnetprivate_a = var.name_subnetprivate_a
  name_subnetprivate_b = var.name_subnetprivate_b
  name_subnetprivate_c = var.name_subnetprivate_c

  cidr_subnetprivate_a = var.cidr_subnetprivate_a
  cidr_subnetprivate_b = var.cidr_subnetprivate_b
  cidr_subnetprivate_c = var.cidr_subnetprivate_c


  name_subnetpublic_a = var.name_subnetpublic_a
  name_subnetpublic_b = var.name_subnetpublic_b
  name_subnetpublic_c = var.name_subnetpublic_c


  cidr_subnetpublic_a = var.cidr_subnetpublic_a
  cidr_subnetpublic_b = var.cidr_subnetpublic_b
  cidr_subnetpublic_c = var.cidr_subnetpublic_c


  name_igw = var.name_igw
  name_eip = var.name_eip

  name_route_public  = var.name_route_public
  name_route_private = var.name_route_private
  name_ec2           = var.name_ec2


}
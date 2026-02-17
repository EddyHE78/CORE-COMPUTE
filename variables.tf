variable "cidr_vpc" {
  description = "cidr vpc"
  type        = string

}


variable "name_vpc" {
  description = "name vpc"
  type        = string

}
##############################
#variable subnet private#
##########################
variable "cidr_subnetprivate_a" {
  description = "cidr subnet private A"
  type        = string

}

variable "cidr_subnetprivate_b" {
  description = "cidr subnet private B"
  type        = string

}


variable "cidr_subnetprivate_c" {
  description = "cidr subnet private C"
  type        = string

}

variable "name_subnetprivate_a" {
  description = "cidr name private A"
  type        = string

}

variable "name_subnetprivate_b" {
  description = "cidr name private B"
  type        = string

}


variable "name_subnetprivate_c" {
  description = "cidr name private C"
  type        = string

}

#########################
#variable subnet public#
##########################

variable "cidr_subnetpublic_a" {
  description = "cidr subnet public A"
  type        = string

}

variable "cidr_subnetpublic_b" {
  description = "cidr subnet public B"
  type        = string

}


variable "cidr_subnetpublic_c" {
  description = "cidr subnet public C"
  type        = string

}

variable "name_subnetpublic_a" {
  description = "cidr name public A"
  type        = string

}

variable "name_subnetpublic_b" {
  description = "cidr name public B"
  type        = string

}


variable "name_subnetpublic_c" {
  description = "cidr name public C"
  type        = string

}



variable "name_igw" {
  description = "name_igw"
  type        = string

}

variable "name_eip" {
  description = "name_eip"
  type        = string

}


variable "name_route_public" {

  description = "name_route_public"
  type        = string

}

variable "name_route_private" {

  description = "name_route_private"
  type        = string

}

variable "name_ec2" {
  description = "name_ec2"
  type        = string


}

variable "region" {
  description = "quel région"
  type        = string


}
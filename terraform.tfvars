## Quel régieon####
region = "eu-west-3"

##############
#Création VPC#
##############

cidr_vpc = "10.0.0.0/16"
name_vpc = "VPC-bonjour"

#####################
#Info subnet private#
#####################


name_subnetprivate_a = "subnetprivate_a"
name_subnetprivate_b = "subnetprivate_b"
name_subnetprivate_c = "subnetprivate_c"

cidr_subnetprivate_a = "10.0.1.0/24"
cidr_subnetprivate_b = "10.0.10.0/24"
cidr_subnetprivate_c = "10.0.20.0/24"

#####################
#Info subnet public#
#####################


name_subnetpublic_a = "subnetpublic_a"
name_subnetpublic_b = "subnetpublic_b"
name_subnetpublic_c = "subnetpublic_c"


cidr_subnetpublic_a = "10.0.100.0/24"
cidr_subnetpublic_b = "10.0.101.0/24"
cidr_subnetpublic_c = "10.0.102.0/24"



##################
#Internet gateway#
##################

name_igw          = "IGWEHE"
name_route_public = "EDDY PUBLIC"

######
#NAT#
######
name_eip           = "EIPEHE"
name_route_private = "EDDY Private"

###INSTANCE EC2#


name_ec2 = "EC2"

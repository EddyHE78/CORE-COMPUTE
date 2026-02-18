output "az_liste" {
  value = module.core-compute.az-checker
}

output "ip_ec2" {
  value = module.core-compute.ec2_public_ip
}


output "vpc_id" {
  value = module.core-compute.public_subnet_ids
}


output "public_subnets" {

  value = module.core-compute.public_subnet_ids

}

output "private_subnets" {

  value = module.core-compute.private_subnet_ids

}

output "allregions" {
  value = module.core-compute.all_regions

}

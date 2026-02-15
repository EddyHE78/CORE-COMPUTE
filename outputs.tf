output "az_liste" {
  value = module.core-compute.az-checker
}

output "ip_ec2" {
  value = module.core-compute.ec2_public_ip
}
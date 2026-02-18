output "az-checker" {
  description = "list of all az avaiable"
  value       = data.aws_availability_zones.az-checker.names
}


output "ec2_public_ip" {
  description = "IP publique de l'instance EC2 "
  value       = aws_instance.ec2.public_ip
}

output "vpc_id" {
  value = aws_vpc.vpc-5SRCJ.id
}

output "public_subnet_ids" {
  value = [
    aws_subnet.subnet_public_a.id,
    aws_subnet.subnet_public_b.id,
    aws_subnet.subnet_public_c.id
  ]
}

output "private_subnet_ids" {
  value = [
    aws_subnet.subnet_private_a.id,
    aws_subnet.subnet_private_b.id,
    aws_subnet.subnet_private_c.id
  ]
}


output "all_regions" {
  value = data.aws_regions.available.names
}




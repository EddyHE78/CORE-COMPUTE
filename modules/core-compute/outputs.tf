output "az-checker" {
  description = "list of all az avaiable"
  value       = data.aws_availability_zones.az-checker.names
}


output "ec2_public_ip" {
  description = "IP publique de l'instance EC2 "
  value       = aws_instance.ec2.public_ip
}

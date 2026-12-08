# Network outpus

output "vpc_id" {
    description = "The id of the vpc "
    value = aws_vpc.main.id
}



output "vpc_cidr_block" {
    description = "The cidr_block of the vpc "
    value = aws_vpc.main.cidr_block
}



output "public_subnet_ids" {
    description = " list of ids of public_subnet "
    value = aws_subnet.public[*].id
}


output "private_subnet_ids" {
    description = " list of ids of private_subnet "
    value = aws_subnet.private[*].id
}



output "public_route_table" {
    description = "The ids of the public route table "
    value = aws_route_table.public.id
}



output "private_route_table" {
    description = "The ids of the private route table "
    value = aws_route_table.private.id
}




output "aws_internet_gateway_id" {
    description = "The id of internet geteway "
    value = aws_internet_gateway.main.id
}



output "private_subnets_assign_public_ip" {
  description = "Whether any private subnet assigns public IPs on launch (should be false)."
  value       = anytrue(aws_subnet.private[*].map_public_ip_on_launch)
}
output "vpc_id" {
  description = "The ID of the VPC"
  value       = aws_vpc.vpc.id
}
output "ava_zone_01" {
  description = "The first availability zone"
  value       = data.aws_availability_zones.availability_zone.names[0]
}
output "main_route_table_id" {
  description = "The ID of the main route table"
  value       = data.aws_route_table.main_route_table.id
}
output "master_node_public_ip" {
  description = "The public IP address of the EC2 instance"
  value       = aws_instance.EC2_instance.public_ip
}
output "worker_node_public_ips" {
  description = "The public IP addresses of the worker nodes"
  value       = aws_instance.worker_nodes[*].public_ip
}
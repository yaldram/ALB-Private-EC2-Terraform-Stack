output "alb_dns_name" {
  description = "The DNS name of the load balancer"
  value       = aws_lb.main.dns_name
}

output "instance_ids" {
  description = "IDs of the EC2 instances"
  value       = aws_instance.app_server[*].id
}

output "instance_private_ips" {
  description = "Private IPs of the EC2 instances"
  value       = aws_instance.app_server[*].private_ip
}

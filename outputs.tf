output "instance1_public_ip" {
  description = "Public IP address of the first web server"
  value       = aws_instance.web1.public_ip
}

output "instance2_public_ip" {
  description = "Public IP address of the second web server"
  value       = aws_instance.web2.public_ip
}

output "load_balancer_endpoint" {
  description = "DNS name of the load balancer"
  value       = aws_lb.web.dns_name
}

output "rds_endpoint" {
  description = "Connection endpoint of the RDS database (address:port)"
  value       = aws_db_instance.mysql.endpoint
}

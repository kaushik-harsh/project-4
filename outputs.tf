output "application_url" {
  description = "HTTP URL of the application."
  value       = "http://${aws_lb.app.dns_name}"
}

output "load_balancer_dns_name" {
  description = "DNS name of the public Application Load Balancer."
  value       = aws_lb.app.dns_name
}

output "rds_endpoint" {
  description = "RDS endpoint (hostname and port)."
  value       = aws_db_instance.app.address
}

output "rds_secret_arn" {
  description = "ARN of the RDS-managed master secret."
  value       = aws_db_instance.app.master_user_secret[0].secret_arn
  sensitive   = true
}

output "vpc_id" {
  description = "ID of the project VPC."
  value       = aws_vpc.main.id
}

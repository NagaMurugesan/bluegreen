output "alb_dns_name" {
  value = aws_lb.alb.dns_name
  description = "ALB DNS name (use this for testing or Route53 alias)"
}

output "blue_instance_public_ip" {
  value = aws_instance.blue.public_ip
}

output "green_instance_public_ip" {
  value = aws_instance.green.public_ip
}

output "active_target_group" {
  value = var.active_color
}

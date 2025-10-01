# Optional: create an A ALIAS to ALB. Set create_route53 = true and provide hosted_zone_id and record_name
resource "aws_route53_record" "alb_record" {
  count = var.create_route53 ? 1 : 0

  zone_id = var.hosted_zone_id
  name    = var.record_name
  type    = "A"

  alias {
    name                   = aws_lb.alb.dns_name
    zone_id                = aws_lb.alb.zone_id
    evaluate_target_health = true
  }
}

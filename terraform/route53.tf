# 既存の Route53 ホストゾーンを参照
data "aws_route53_zone" "main" {
  name = "example.com"
}

# ALB を指す A レコード（エイリアス）→ wp.<hosted_zone> になる
resource "aws_route53_record" "wp" {
  zone_id = data.aws_route53_zone.main.zone_id
  name    = "wp"
  type    = "A"

  alias {
    name                   = aws_lb.this.dns_name
    zone_id                = aws_lb.this.zone_id
    evaluate_target_health = true
  }
}

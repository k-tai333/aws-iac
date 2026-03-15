# Amazon Linux 2023 AMI
data "aws_ssm_parameter" "al2023_ami" {
  name = "/aws/service/ami-amazon-linux-latest/al2023-ami-kernel-6.1-x86_64"
}

# EC2
resource "aws_instance" "app_1a" {
  ami                         = data.aws_ssm_parameter.al2023_ami.value
  instance_type               = var.instance_type
  subnet_id                   = local.public_subnet_ids[0]
  vpc_security_group_ids      = [aws_security_group.app.id]
  iam_instance_profile        = aws_iam_instance_profile.ec2.name
  associate_public_ip_address = true

  tags = {
    Name = "${var.name_prefix}-App01"
    web  = "true"
  }
}

resource "aws_instance" "app_1c" {
  ami                         = data.aws_ssm_parameter.al2023_ami.value
  instance_type               = var.instance_type
  subnet_id                   = local.public_subnet_ids[1]
  vpc_security_group_ids      = [aws_security_group.app.id]
  iam_instance_profile        = aws_iam_instance_profile.ec2.name
  associate_public_ip_address = true

  tags = {
    Name = "${var.name_prefix}-App02"
    web  = "true"
  }
}

# ALB ターゲットグループへ登録
resource "aws_lb_target_group_attachment" "app_1a" {
  target_group_arn = aws_lb_target_group.app_http.arn
  target_id        = aws_instance.app_1a.id
  port             = 80
}

resource "aws_lb_target_group_attachment" "app_1c" {
  target_group_arn = aws_lb_target_group.app_http.arn
  target_id        = aws_instance.app_1c.id
  port             = 80
}

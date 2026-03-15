# terraform apply 後に aws-cli で上書きする
resource "aws_secretsmanager_secret" "rds_credentials" {
  name = "${var.name_prefix}-rds-credentials"
}

resource "aws_secretsmanager_secret_version" "rds_credentials" {
  secret_id   = aws_secretsmanager_secret.rds_credentials.id
  secret_string = jsonencode({
    dbName       = "dummy"
    dbUserName   = "dummy"
    dbPassword   = "dummydummy"
  })

  lifecycle {
    ignore_changes = [secret_string]
  }
}

# EC2（WordPress）がこのシークレットを読むための権限（シークレットとセットで管理）
resource "aws_iam_role_policy" "ec2_secrets_rds" {
  name   = "${var.name_prefix}-ec2-secrets-rds"
  role   = aws_iam_role.ec2_ssm.id
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect   = "Allow"
        Action   = "secretsmanager:GetSecretValue"
        Resource = aws_secretsmanager_secret.rds_credentials.arn
      }
    ]
  })
}

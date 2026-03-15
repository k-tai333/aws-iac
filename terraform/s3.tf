# S3 バケット（WordPress 画像用・WP Offload Media Lite 用）
resource "aws_s3_bucket" "wp_media" {
  bucket        = "${var.name_prefix}-wp-media"
  force_destroy = true #　学習用

  tags = {
    Name = "${var.name_prefix}-wp-media"
  }
}

resource "aws_s3_bucket_versioning" "wp_media" {
  bucket = aws_s3_bucket.wp_media.id

  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "wp_media" {
  bucket = aws_s3_bucket.wp_media.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

# 画像公開のためパブリックアクセスを許可
resource "aws_s3_bucket_public_access_block" "wp_media" {
  bucket = aws_s3_bucket.wp_media.id

  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
}

resource "aws_s3_bucket_policy" "wp_media" {
  bucket = aws_s3_bucket.wp_media.id

  depends_on = [aws_s3_bucket_public_access_block.wp_media]

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid       = "AllowPublicRead"
        Effect    = "Allow"
        Principal = "*"
        Action    = "s3:GetObject"
        Resource  = "${aws_s3_bucket.wp_media.arn}/*"
      }
    ]
  })
}

# S3 バケット（Ansible SSM のファイル転送用・非公開）
resource "aws_s3_bucket" "ansible_ssm" {
  bucket        = "${var.name_prefix}-ansible-ssm"
  force_destroy = true #　学習用

  tags = {
    Name = "${var.name_prefix}-ansible-ssm"
  }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "ansible_ssm" {
  bucket = aws_s3_bucket.ansible_ssm.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

resource "aws_s3_bucket_public_access_block" "ansible_ssm" {
  bucket = aws_s3_bucket.ansible_ssm.id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

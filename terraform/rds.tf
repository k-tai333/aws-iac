# RDS Subnet Group
resource "aws_db_subnet_group" "this" {
  name       = "${var.name_prefix}-db-subnet-group"
  subnet_ids = local.private_subnet_ids

  tags = {
    Name = "${var.name_prefix}-db-subnet-group"
  }
}

# RDS Parameter Group
resource "aws_db_parameter_group" "this" {
  name   = "${var.name_prefix}-mysql-8-4"
  family = "mysql8.4"

  tags = {
    Name = "${var.name_prefix}-mysql-param-group"
  }
}

# RDS Option Group（監査ログ用 MariaDB Audit Plugin）
resource "aws_db_option_group" "this" {
  name                     = "${lower(var.name_prefix)}-mysql84-audit"
  option_group_description = "MySQL 8.4 with MariaDB Audit Plugin for CloudWatch"
  engine_name              = "mysql"
  major_engine_version     = "8.4"

  option {
    option_name = "MARIADB_AUDIT_PLUGIN"
  }

  tags = {
    Name = "${var.name_prefix}-mysql84-audit"
  }
}

locals {
  rds_credentials = jsondecode(aws_secretsmanager_secret_version.rds_credentials.secret_string)
}

# RDS Instance
resource "aws_db_instance" "this" {
  identifier = "${var.name_prefix}-rds"

  engine         = "mysql"
  engine_version = "8.4"
  instance_class = "db.t3.micro"

  allocated_storage     = 20
  max_allocated_storage = 100
  storage_type          = "gp3"
  storage_encrypted     = true

  db_name  = local.rds_credentials.dbName
  username = local.rds_credentials.dbUserName
  password = local.rds_credentials.dbPassword

  db_subnet_group_name   = aws_db_subnet_group.this.name
  vpc_security_group_ids = [aws_security_group.rds.id]
  publicly_accessible    = false

  multi_az                = false
  availability_zone       = "ap-northeast-1a"
  backup_retention_period = 7
  backup_window           = "03:00-04:00"
  maintenance_window      = "mon:04:00-mon:05:00"
  parameter_group_name    = aws_db_parameter_group.this.name
  option_group_name      = aws_db_option_group.this.name
  enabled_cloudwatch_logs_exports = ["audit", "error"]

  deletion_protection = false
  skip_final_snapshot = true

  tags = {
    Name = "${var.name_prefix}-rds"
  }
}

# Security Group for RDS Aurora Serverless
resource "aws_security_group" "rds_sg" {
  name   = "rds-serverless-sg"
  vpc_id = var.vpc_id

  ingress {
    from_port       = 5432
    to_port         = 5432
    protocol        = "tcp"
    security_groups = [var.private_sg_id, var.public_sg_id]
  }

  tags = {
    Name        = "${var.account_username}.${var.region}.rds-sg.${var.project}.${var.environment}"
    environment = var.environment
    project     = var.project
    region      = var.region
  }
}

# Subnet Group for RDS Aurora Serverless
resource "aws_db_subnet_group" "db_subnet_group" {
  name       = "${var.project}-${var.environment}-db-subnet-group"
  subnet_ids = var.public_subnet_ids

  tags = {
    Name        = "${var.account_username}.${var.region}.aurora-subnet-group.${var.project}.${var.environment}"
    environment = var.environment
    project     = var.project
    region      = var.region
  }
}

# Cluster Aurora Serverless v2
resource "aws_rds_cluster" "rds_cluster" {
  cluster_identifier     = var.cluster_identifier
  engine                 = var.engine
  engine_mode            = var.engine_mode
  engine_version         = var.engine_version
  database_name          = var.db_name
  master_username        = var.db_username
  master_password        = var.db_password
  db_subnet_group_name   = aws_db_subnet_group.db_subnet_group.name
  vpc_security_group_ids = [aws_security_group.rds_sg.id]
  skip_final_snapshot    = true

  serverlessv2_scaling_configuration {
    max_capacity = 2.0
    min_capacity = 0.5
  }
}

# Cluster Instance Aurora Serverless v2
resource "aws_rds_cluster_instance" "rds_instance" {
  identifier         = "dev-aurora-instance"
  cluster_identifier = aws_rds_cluster.rds_cluster.id
  instance_class     = "db.serverless"
  engine             = aws_rds_cluster.rds_cluster.engine
  engine_version     = aws_rds_cluster.rds_cluster.engine_version
}

provider "aws" {
  region = "${var.region}"
}

# provider "postgresql" {
#   host            = aws_rds_cluster.aurora.endpoint
#   port            = 5432
#   database        = "postgres" # Conecta no banco padrão para criar os novos
#   username        = var.db_username
#   password        = var.db_password
#   sslmode         = "require"
#   connect_timeout = 15
# }
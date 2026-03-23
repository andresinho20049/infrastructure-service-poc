# # Database for Authentication Service
# resource "postgresql_database" "auth_db" {
#   count             = var.create_bastion ? 1 : 0
#   name              = "auth_db"
#   owner             = var.db_username
#   connection_limit  = -1
#   allow_connections = true

#   depends_on = [aws_rds_cluster_instance.rds_instance, aws_instance.bastion]
# }

# # Database for the Spring GraphQL API
# resource "postgresql_database" "app_db" {
#   count             = var.create_bastion ? 1 : 0
#   name              = "app_db"
#   owner             = var.db_username
#   connection_limit  = -1
#   allow_connections = true

#   depends_on = [aws_rds_cluster_instance.rds_instance, aws_instance.bastion]
# }

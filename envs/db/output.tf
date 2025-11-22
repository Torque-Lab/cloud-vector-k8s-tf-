output "postgres_instance_connection_name" {
  value = module.pg_db.instance_connection_name
}
output "database_name" {
  value = module.pg_db.database_name
}
output "db_username" {
  value = module.pg_db.db_username
}
output "db_password" {
  value = module.pg_db.db_password
  sensitive = true
}
output "public_ip_address" {
  value = module.pg_db.public_ip_address
}
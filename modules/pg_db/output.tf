output "instance_connection_name" {
  description = "The connection name of the Cloud SQL instance (project:region:name)."
  value       = google_sql_database_instance.postgres_instance.connection_name
}

output "database_name" {
  description = "The name of the application database."
  value       = google_sql_database.my_postgres_db.name
}

output "db_username" {
  description = "The username for the application database."
  value       = google_sql_user.postgres_user.name
}

output "db_password" {
  description = "The generated password for the application database."
  value       = random_password.postgres_password.result
  sensitive   = true 
}

output "public_ip_address" {
  description = "The public IP address of the instance, if public IP is enabled."
  value       = google_sql_database_instance.postgres_instance.public_ip_address
}
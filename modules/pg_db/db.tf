
resource "google_sql_database_instance" "postgres_instance" {
  database_version = var.database_version
  name             = var.instance_name
  project          = var.project_id
  region           = var.region
  settings {
    tier = var.tier
    ip_configuration {
      ipv4_enabled = true
    authorized_networks {
    name  = "allow-all"
    value = "0.0.0.0/0"
  }
    }
    
    edition = var.edition
    backup_configuration {
      enabled            = false
      binary_log_enabled = false
    }
  }
  deletion_protection  = false
}


resource "google_sql_database" "my_postgres_db" {
  name     = var.db_name
  instance = google_sql_database_instance.postgres_instance.name
  project  = var.project_id
  
}
resource "random_password" "postgres_password" {
  length  = 16
  special = true
  override_special = "!#$%&*()_-"
}

resource "google_sql_user" "postgres_user" {
  name     = var.db_user
  instance = google_sql_database_instance.postgres_instance.name
  project  = var.project_id
  password = random_password.postgres_password.result
}
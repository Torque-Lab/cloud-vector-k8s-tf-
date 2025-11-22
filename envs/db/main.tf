
module "pg_db" {
  source = "../../modules/pg_db" 
  project_id    = "cloud-vector-k8s"
  region        = "us-central1"
  instance_name = "prod-cloud-vector-db"
  tier = "db-f1-micro"
  edition = "ENTERPRISE"
  db_user       = "my_user"
  database_version = "POSTGRES_16"

  
}


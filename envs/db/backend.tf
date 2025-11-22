terraform {
  backend "gcs" {
    bucket  = "my-tf-states-backend"
    prefix  = "prod/db/pg_db/terraform.tfstate"
  }
}

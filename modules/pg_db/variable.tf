variable "project_id" {
  description = "This is project ID to create the resources in."
  type        = string
}

variable "region" {
  description = "This is region for the Cloud SQL instance."
  type        = string
  default     = "us-central1"
}

variable "instance_name" {
  description = "This is name of the Cloud SQL Postgres instance."
  type        = string
}

variable "database_version" {
  description = "This is PostgreSQL database version."
  type        = string
  default     = "POSTGRES_18"
}

variable "tier" {
  description = "This is machine type for the instance (e.g., db-f1-micro)."
  type        = string
  default     = "db-f1-micro"
}

variable "db_name" {
  description = "This is name of the application database."
  type        = string
  default     = "my_postgres_db"
}

variable "edition" {
  description = "This is edition for the Cloud SQL instance."
  type        = string
  default     = "ENTERPRISE_PLUS"
}

variable "db_user" {
  description = "This is name of the application database user."
  type        = string
  default     = "app_user"
}
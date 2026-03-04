variable "create_aurora_cluster" {
  description = "Boolean variable to indicate whether to create a oracle cluster instance"
  type        = bool
  default     = false
}

##  Configuration variables 
variable "aurora_cluster_configs" {
  description = "Aurora Cluster  configurations"
  type        = map(any)
  default     = {}
}

variable "cms_rds_kms_key_arn" {
  description = "ARN for CMS RDS KMS key"
  type = string
}

variable "monitoring_role_arn" {
  description = "ARN for Monitoring role"
  type = string
}

variable "postgres_db_password" {
  type = string
  description = "Initial database password for Oracle instance being created"
  default = "Keep!ngUpW!thT3ch"
  sensitive = true
}

variable "postgres_dflt_sg_id" {
  description = "Security Group ID value for Postgres Security Group"
  type = string
}
variable "db_param_group_configs" {
  description = "RDS database parameter group configurations"
  type        = map(any)
  default     = {}
}

variable "create_db_parameter_grp" {
  description = "Boolean variable to indicate whether to create a oracle instance"
  type        = bool
}
variable "cluster_param_group_configs" {
  description = "RDS cluster parameter group configurations"
  type        = map(any)
  default     = {}
}

variable "create_cluster_parameter_grp" {
  description = "Boolean variable to indicate whether to create a cluster parameter group"
  type        = bool
}

variable "db_cluster_parameter_group_parameters" {
  description = "A map of parameters for different database cluster types."
  type = map(list(object({
    name            = string
    value           = string
    apply_method    = string
  })))
}

## Global variables
#
variable "env" {
  type        = string
  description = "The AWS environment"
  default = "dev"
}

variable "region" {
  type = string
  description = "AWS region to use"
  default = "us-east-1"
}

variable "vpc_name" {
  description = "Name of VPC"
  type        = string
  default = "uacs-lab1-vpc"    ##  If environment is dev then "uacs-lab1-vpc" else if prod then ""
}

# DMT Tag variables
variable "component_id" {
  type = string
  description = "Value for Component ID"
  default = "1348013"
}


variable "component" {
  type = string
  description = "Component name"
  default = "BDR - Big Data Reservoir"
}


variable "subcomponent_id" {
  type = string
  description = "Value for Sub Component ID"
  default = "COMP-977"
}


variable "subcomponent" {
  type = string
  description = "Component name"
  default = "DMT - Data Modeling Tool"
}


variable "product_line" {
  type = string
  description = "Value for Product Line"
  default = "Enterprise Infrastructure Product Line"
}

variable "business_area" {
  type = string
  description = "Value for Business Area"
  default = "IT"
}

variable "business_product" {
  type = string
  description = "Value for Business Product"
  default = "IT Management Services"
}

variable "owner" {
  description = "Owner of the AWS Resources"
  type        = string 
  default     = "Hung Nguyen"
}

/*
variable "ppa_programcode" {
  description = "PPA Program Code"
  type        = string 
  default     = "SITMS0"
}

variable "ppa_program" {
  description = "PPA Program"
  type        = string 
  default     = "IT Management Services"
}

variable "om_ppa_programcode" {
  description = "PPA Program Code"
  type        = string 
  default     = "SITMS0"
}

variable "om_ppa_program" {
  description = "PPA Program "
  type        = string 
  default     = "IT Management Services"
}
*/

###

variable "monitoring_role" {
  description = "Name of the monitoring role"
  type        = string
  default     = null
}


variable "cms_rds_kms_key" {
  description = "Name of the CMS RDS KMS key"
  type = string
  default = null
}


##  Boolean Variables to indicate creation of objects

variable "create_rdsdb_instance" {
  description = "Boolean variable to indicate whether to create a oracle instance"
  type        = bool
  default     = false
}

variable "create_db_parameter_grp" {
  description = "Boolean variable to indicate whether to create a database parameter group"
  type        = bool
}

variable "create_cluster_parameter_grp" {
  description = "Boolean variable to indicate whether to create a cluster parameter group"
  type        = bool
}

variable "create_rds_default_sg" {
  description = "Boolean variable to indicate whether to create a rds security group"
  type        = bool
}

variable "create_aurora_cluster" {
  description = "Boolean variable to indicate whether to create a oracle cluster instance"
  type        = bool
  default     = false
}

##  Configuration variables 
variable "rds_database_configs" {
  description = "RDS database configurations"
  type        = map(any)
  default     = {}
}

variable "aurora_cluster_configs" {
  description = "Aurora Cluster  configurations"
  type        = map(any)
  default     = {}
}

variable "db_param_group_configs" {
  description = "RDS database parameter group configurations"
  type        = map(any)
  default     = {}
}

variable "cluster_param_group_configs" {
  description = "RDS cluster parameter group configurations"
  type        = map(any)
  default     = {}
}

variable "rds_default_sg_configs" {
  description = "Default RDS database security group configurations"
  type        = map(any)
  default     = {}
}

variable "db_cluster_parameter_group_parameters" {
  description = "A map of parameters for different database cluster types."
  type = map(list(object({
    name            = string
    value           = string
    apply_method    = string
  })))
}


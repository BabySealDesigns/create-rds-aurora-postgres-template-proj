
##  Boolean Variables
variable "create_rds_default_sg" {
  description = "Boolean variable to indicate whether to create a oracle instance"
  type        = bool
}

variable "rds_default_sg_configs" {
  description = "Default RDS database security group configurations"
  type        = map(any)
  default     = {}
}

variable "dmt_vpc_id" {
    description = "VPC ID for the VPC being used"
    type        = string
    default     = null 
}



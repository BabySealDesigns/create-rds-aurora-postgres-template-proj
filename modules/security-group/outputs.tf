output "database_security_group_ids" {
    description = "Default or main security group defining the ingress and egress rules for RDS and Aurora Cluster instances"
    value = [for secgrp in module.rds_default_sg : secgrp.security_group_id]
}

##  Postgres should be the first entry in the configuration variable for the security groups
output "postgres_dflt_sg_id" {
    description = "Default or main security group defining the ingress and egress rules for RDS Postgres and Postgres Aurora Cluster instances"
    value =  length(module.rds_default_sg) > 0 ? [for secgrp in module.rds_default_sg : secgrp.security_group_id][0] : null
}
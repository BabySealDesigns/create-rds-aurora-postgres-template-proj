output "database_security_group_ids" {
    description = "Default or main security group defining the ingress and egress rules for RDS and Aurora Cluster instances"
    value = module.db_default_sg[*]
}

output "postgres_dflt_sg_id" {
    description = "Default or main security group defining the ingress and egress rules for RDS Postgres and Postgres Aurora Cluster instances"
    value = module.db_default_sg
}
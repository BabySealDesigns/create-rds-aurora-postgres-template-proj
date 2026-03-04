data "aws_vpc" "dmt_vpc" {
    filter {
        name = "tag:Name"
        values = [var.vpc_name]
    }
}

data "aws_iam_role" "monitoring_role" {
  name = var.monitoring_role
} 

data "aws_kms_key" "cms_rds_kms_key" {
  key_id = var.cms_rds_kms_key    
}

module "db_parm_grp" {
    source = "./modules/db-parm-grp"
    create_db_parameter_grp = var.create_db_parameter_grp
    db_param_group_configs = var.db_param_group_configs
}

module "db_default_sg" {
    source = "./modules/security-group"
    dmt_vpc_id = data.aws_vpc.dmt_vpc.id
    rds_default_sg_configs = var.rds_default_sg_configs 
    create_rds_default_sg = var.create_rds_default_sg
}

module "cluster_parm_grp" {
    source = "./modules/cluster-parm-grp"
    create_cluster_parameter_grp = var.create_cluster_parameter_grp
    cluster_param_group_configs = var.cluster_param_group_configs
    db_cluster_parameter_group_parameters = var.db_cluster_parameter_group_parameters
}

module "rds_databases" {
  source = "./modules/rds-db"
  create_rdsdb_instance = var.create_rdsdb_instance
  rds_database_configs = var.rds_database_configs
  monitoring_role_arn = data.aws_iam_role.monitoring_role.arn
  cms_rds_kms_key_arn  = data.aws_kms_key.cms_rds_kms_key.arn
  postgres_dflt_sg_id = module.db_default_sg.postgres_dflt_sg_id
}

module "aurora_clusters" {
  source = "./modules/aurora-cluster"
  create_aurora_cluster = var.create_aurora_cluster
  aurora_cluster_configs = var.aurora_cluster_configs
  cms_rds_kms_key_arn = data.aws_kms_key.cms_rds_kms_key.arn
  monitoring_role_arn = data.aws_iam_role.monitoring_role.arn
  postgres_dflt_sg_id = module.db_default_sg.postgres_dflt_sg_id
}


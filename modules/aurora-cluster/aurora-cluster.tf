locals {
    vpc_name = "uacs-lab1-vpc"
}

data "aws_availability_zones" "available" {
  state = "available"
  
    filter {
    name   = "region-name"
    values = ["us-east-1"]
  }
}

data "aws_vpc" "dmt_vpc" {
    filter {
        name = "tag:Name"
        values = [local.vpc_name]
    }
}

data "aws_db_subnet_group" "db_subnet_grp" {
  name = "main_subnet_group"
}


module "aurora_cluster" {
    
    source = "git::https://github.com/terraform-aws-modules/terraform-aws-rds-aurora.git?ref=dad2482222e16cf62ba528c5bb15185b6f584d9d"  ##  Version 9.15.0   


    for_each =  var.create_aurora_cluster  ? var.aurora_cluster_configs : {}

#  Boolean variables for creating associated AWS resources
#  For this example, the associated AWS resources have already been created. 
#  Subnet Groups and IAM Role needed for monitoring role can only be created by UACS

    create_db_parameter_group                       = each.value.create_db_parameter_group
    create_db_subnet_group                          = each.value.create_db_subnet_group
    create_security_group                           = each.value.create_security_group
    create_monitoring_role                          = each.value.create_monitoring_role
    create_db_cluster_parameter_group               = each.value.create_db_cluster_parameter_group

## Main Cluster Creation Parameter Information
    create                                          = var.create_aurora_cluster
    name                                            = each.value.name
    engine                                          = each.value.engine
    engine_version                                  = each.value.engine_version
    engine_mode                                     = each.value.engine_mode
    allow_major_version_upgrade                     = each.value.allow_major_version_upgrade
    auto_minor_version_upgrade                      = each.value.auto_minor_version_upgrade
    deletion_protection                             = each.value.deletion_protection
    apply_immediately                               = each.value.apply_immediately
    is_primary_cluster                              = each.value.is_primary_cluster
    db_cluster_parameter_group_name                 = each.value.db_cluster_parameter_group_name
    database_insights_mode                          = each.value.database_insights_mode
    ca_cert_identifier                              = each.value.ca_cert_identifier
    kms_key_id                                      = var.cms_rds_kms_key_arn
    publicly_accessible                             = each.value.publicly_accessible
    autoscaling_enabled                             = each.value.autoscaling_enabled
    iam_database_authentication_enabled             = each.value.iam_database_authentication_enabled 


## Cluster Networking Parameters 
    vpc_id                                          = data.aws_vpc.dmt_vpc.id
    db_subnet_group_name                            = data.aws_db_subnet_group.db_subnet_grp.name
    availability_zones                              = ["${data.aws_availability_zones.available.names[0]}", "${data.aws_availability_zones.available.names[1]}"]     ## us-east-1a / us-east-1b / us-east-1c   ##each.value.availability_zones
    vpc_security_group_ids                          = [var.postgres_dflt_sg_id] 
    port                                            = each.value.port
    network_type                                    = each.value.network_type

## Master User and Initital Database Information
    database_name                                   = each.value.database_name
    master_username                                 = each.value.master_username
    master_password                                 = var.postgres_db_password 
    manage_master_user_password                     = each.value.manage_master_user_password
    manage_master_user_password_rotation            = each.value.manage_master_user_password_rotation

##  Storage parameters
    storage_type                                    = each.value.storage_type
    storage_encrypted                               = each.value.storage_encrypted

##  Backup and Maintenance Windows Parameters
    backup_retention_period                         = each.value.backup_retention_period
    preferred_backup_window                         = each.value.preferred_backup_window
    preferred_maintenance_window                    = each.value.preferred_maintenance_window

## Cluster Snapshot Parameters
    copy_tags_to_snapshot                           = each.value.copy_tags_to_snapshot
    final_snapshot_identifier                       = each.value.final_snapshot_identifier
    skip_final_snapshot                             = each.value.skip_final_snapshot

##  Cloudwatch Parameters
    create_cloudwatch_log_group                     = each.value.create_cloudwatch_log_group 
    cloudwatch_log_group_class                      = each.value.cloudwatch_log_group_class
    cloudwatch_log_group_retention_in_days          = each.value.cloudwatch_log_group_retention_in_days 
    cloudwatch_log_group_kms_key_id                 = var.cms_rds_kms_key_arn
    cloudwatch_log_group_skip_destroy               = each.value.cloudwatch_log_group_skip_destroy 
    enabled_cloudwatch_logs_exports                  = each.value.enabled_cloudwatch_logs_exports
    monitoring_role_arn                             = var.monitoring_role_arn
    monitoring_interval                             = each.value.monitoring_interval

##  Cluster Monitoring Parameters
    cluster_performance_insights_enabled            = each.value.cluster_performance_insights_enabled  
    cluster_performance_insights_kms_key_id         = var.cms_rds_kms_key_arn
    cluster_performance_insights_retention_period   = each.value.cluster_performance_insights_retention_period
    cluster_scalability_type                        = each.value.cluster_scalability_type
    cluster_monitoring_interval                     = each.value.cluster_monitoring_interval


 ##  Instances definition variable   
    instances                                       = each.value.instances

   tags = {
        Name = each.value.name
        KeepOn = each.value.keep_on_tag
    }
}


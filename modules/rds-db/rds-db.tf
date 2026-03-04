

module "db_instance" {
    # checkov:skip=CKV_AWS_133:Ensure that RDS instances has backup policy
    # checkov:skip=CKV_AWS_157:Ensure that RDS instances have Multi-AZ enabled
    source = "git::https://github.com/terraform-aws-modules/terraform-aws-rds.git?ref=9122d19b2ff1e9114ae328fec988715cdd56bf5f"  ##  Version 6.12.0   9c188514304cba0c05bfd88d219e676cb518e710" # commit hash of version 6.3.0
  

    for_each =  var.create_rdsdb_instance  ? var.rds_database_configs : {}
    
    create_db_instance   = var.create_rdsdb_instance 
    identifier           = each.value.identifier
  
    engine               = each.value.engine
    engine_version       = each.value.engine_version
    major_engine_version = each.value.major_engine_version  
    family               = each.value.family                
    instance_class       = each.value.instance_class
    license_model        = each.value.license_model
    auto_minor_version_upgrade  = each.value.auto_minor_version_upgrade  

    allocated_storage     = each.value.allocated_storage
    max_allocated_storage = each.value.max_allocated_storage
    storage_type          = each.value.storage_type
    storage_encrypted     = true
  
    db_name                     = each.value.db_name
    username                    = each.value.username
    password                    = var.postgres_db_password 
    port                        = each.value.port
    publicly_accessible         = false
    manage_master_user_password = false
    iam_database_authentication_enabled   = each.value.iam_database_authentication_enabled
    
  
    multi_az                    = false
    db_subnet_group_name        = each.value.db_subnet_group_name 
    vpc_security_group_ids      = [var.postgres_dflt_sg_id] 

                            
    maintenance_window              = each.value.maintenance_window
    backup_window                   = each.value.backup_window
    enabled_cloudwatch_logs_exports = each.value.enabled_cloudwatch_logs_exports
    create_cloudwatch_log_group     = true
  
    backup_retention_period         = each.value.backup_retention_period
    skip_final_snapshot             = true
    deletion_protection             = false
    apply_immediately               = true
    copy_tags_to_snapshot           = true
  
    performance_insights_enabled          = true
    performance_insights_retention_period = each.value.performance_insights_retention_period
    monitoring_role_arn                   = var.monitoring_role_arn
    monitoring_interval                   = each.value.monitoring_interval
    kms_key_id                            = var.cms_rds_kms_key_arn
    performance_insights_kms_key_id       = var.cms_rds_kms_key_arn
    cloudwatch_log_group_kms_key_id       = var.cms_rds_kms_key_arn
    cloudwatch_log_group_retention_in_days = each.value.cloudwatch_log_group_retention_in_days
  
    create_db_parameter_group           = false
    parameter_group_name                = each.value.parameter_group_name
    create_db_option_group              = false

    tags = {
      Name = "${each.value.identifier}"
      KeepOn = each.value.keep_on_tag

    }
    
    
  }

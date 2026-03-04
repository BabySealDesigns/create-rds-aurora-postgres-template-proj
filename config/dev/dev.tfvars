## Global variable that are used by more than on module type 

env = "dev"
monitoring_role = "uspto-bdr-lab-service-role-7"  ## arn:aws:iam::024877424766:role/uspto-dev/uspto-bdr-lab-service-role-7
cms_rds_kms_key = "alias/cmk-rds-dat" ##  You Need tt change for your AWS Account
region = "us-east-1"
vpc_name = "uacs-lab1-vpc" 

##  Cluster parameter variable

db_cluster_parameter_group_parameters = {
  "aurora-postgresql" = [
        {
          name = "log_connections"    # Logs successful connections
		  value = 1
          apply_method = "immediate"
        },
        {
          name = "log_disconnections"    # Logs session termination 
		  value = 1
          apply_method = "immediate"
        },
      {
          name = "log_hostname"      # Logs client hostnames
		  value = 1
          apply_method = "immediate"
      },
      {       
          name = "shared_preload_libraries"
          value = "pg_stat_statements,pg_tle,pg_cron,pgaudit,orafce,auto_explain,pg_prewarm,pg_hint_plan,pg_bigm,pg_similarity,plprofiler,pglogical"
          apply_method = "pending-reboot"
      },
      {
          name = "log_destination"
          value = "csvlog"
          apply_method = "immediate"
      },
      {
          name = "log_line_prefix" 
          value = "%m:%r:%u@%d:[%p]:%l:%e:%s:%v:%x:%c:%q%a:"   
          apply_method = "immediate"
      },
      {
          name = "log_statement"   # Logs DDL statements (e.g., CREATE, ALTER, DROP) 
          value = "ddl"
          apply_method = "immediate"  
      },
      {
          name = "log_min_messages"
          value = "WARNING"
          apply_method = "immediate"
      },
      {
          name = "log_min_error_statement"
          value = "WARNING"
          apply_method = "immediate"
      },
      {
          name = "debug_print_parse"
          value = 0
          apply_method = "immediate"
      },
      {
          name = "debug_print_rewritten"
          value = 0
          apply_method = "immediate"
      },
      {
          name = "debug_print_plan"
          value = 0
          apply_method = "immediate"
      },
      {
          name = "debug_pretty_print"
          value = 1
          apply_method = "immediate"
      },
      {
          name = "log_error_verbosity"
          value = "verbose"
          apply_method = "immediate"
      },
      {
          name = "password_encryption"
          value = "scram-sha-256"
          apply_method = "immediate"
      },
      {
          name = "ssl_min_protocol_version"
          value = "TLSv1.3"
          apply_method = "immediate"
      },
      {
          name = "rds.force_ssl"   # Enforce SSL connections
          value = 1
          apply_method = "immediate"
      },
      {
          name = "log_replication_commands"
          value = 1
          apply_method = "immediate"
      },
      {
        name = "log_rotation_age"
        value = 60
        apply_method = "immediate"
      },
      {
        name = "log_rotation_size"
        value = 100000
        apply_method = "immediate"
      },
      {
        name = "pgaudit.log"
        value = "ddl"
        apply_method = "immediate"
      },
      {
        name = "ssl_ciphers"
        value = "DHE-RSA-AES128-SHA,DHE-RSA-AES128-SHA256,DHE-RSA-AES128-GCM-SHA256,DHE-RSA-AES256-SHA,DHE-RSA-AES256-SHA256,DHE-RSA-AES256-GCM-SHA384,ECDHE-RSA-AES128-SHA,ECDHE-RSA-AES128-SHA256,ECDHE-RSA-AES128-GCM-SHA256,ECDHE-RSA-AES256-SHA,ECDHE-RSA-AES256-SHA384,ECDHE-RSA-AES256-GCM-SHA384,TLS_RSA_WITH_AES_256_GCM_SHA384,TLS_RSA_WITH_AES_256_CBC_SHA,TLS_RSA_WITH_AES_128_GCM_SHA256,TLS_RSA_WITH_AES_128_CBC_SHA256,TLS_RSA_WITH_AES_128_CBC_SHA,TLS_ECDHE_RSA_WITH_CHACHA20_POLY1305_SHA256,TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384,TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA,TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256,TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA,TLS_AES_128_GCM_SHA256,TLS_AES_256_GCM_SHA384,TLS_ECDHE_ECDSA_WITH_AES_256_GCM_SHA384,ECDHE-ECDSA-AES256-GCM-SHA384"
        apply_method = "immediate"
      },
      {
          name  = "client_encoding"
          value = "utf8"
          apply_method = "immediate"
      }
  ]
}

##  In this template the dependant AWS resources for RDS Postgres and/or Aurora Postgres Cluster are created independently to have the ability 
##  to be used acrossed multiple database/cluster instances and can be modified independently if needed.
##
##  Boolean variables to determine if AWS resource will be creates
create_rds_default_sg = true        # Toggle true/false to create DB option group or not
create_db_parameter_grp = true      # Toggle true/false to create DB parameter group or not
create_cluster_parameter_grp = true  # Toggle true/false to create cluster parameter group
create_rdsdb_instance      = false   # Toggle true/false to create or delete DB instance
create_aurora_cluster   = true       # Toggle true/false to create or delete aurora cluster

##  Note
##  To delete an individual parameter group, remove or comment out the database configuration entry section from the configuration variable 
##  If there is only one entry for a type, you can set the boolean variable to false 

rds_default_sg_configs = {
  dflt_db_sg_1 = {
    name = "dmt-default-postgres-sg"
    description = "RDS Postgres default Inbound security group rule"

    ingress_with_cidr_blocks = [
      {
      from_port    = 5435
      to_port      = 5435
      protocol     = "tcp"
      cidr_blocks  = "10.0.0.0/8" 
      }
    ]

    egress_with_cidr_blocks = [
    {
      rule         = "all-all"
      cidr_blocks  = "10.0.0.0/8"
    }
  ]    
  }
}

db_param_group_configs = { 
/*
  db_parm_group_1 = {    
      name = "rds-postgres-17-db-parameter-group"     
      description = "Customized Database Parameter Group for RDS Postgres v17 databases that includes USPTO security hardening requirements"
      use_name_prefix = false
      family = "postgres17"
      skip_destroy = true

      parameters = [
        {
          name = "log_connections"   # Log successful connections
		      value = 1
        },
        {
          name = "log_disconnections"   # Log successful disconnections
		      value = 1
        },
      {
          name = "log_hostname"  # Log all statements (or set a threshold)
		      value = 1
      },
      {
          name = "shared_preload_libraries"
          value = "pg_stat_statements,pg_tle,pg_cron,pgaudit,orafce,auto_explain,pg_prewarm,pg_hint_plan,pg_bigm,pg_similarity,plprofiler,pglogical"
          apply_method = "pending-reboot"
      },
      {
          name = "log_destination"  # Send logs to stderr (CloudWatch Logs)
          value = "csvlog"
      },
      {
          name = "log_line_prefix"      # Standardized log line prefix
          value = "%m:%r:%u@%d:[%p]:%l:%e:%s:%v:%x:%c:%q%a:"   
      },
      {
          name = "log_checkpoints"
          value = 1
      },
      {
          name = "log_statement"     # Log all statements (or 'ddl', 'mod')
          value = "ddl"
      },
      {
          name  = "client_encoding"
          value = "utf8"
      },
      {
          name = "log_min_messages"
          value = "WARNING"
      },
      {
          name = "log_min_error_statement"
          value = "WARNING"
      },
      {
          name = "debug_print_parse"
          value = 0
      },
      {
          name = "debug_print_rewritten"
          value = 0
      },
      {
          name = "debug_print_plan"
          value = 0
      },
      {
          name = "debug_pretty_print"
          value = 1
      },
      {
          name = "log_error_verbosity"    # Adjust as needed (e.g., 'verbose' for more detail)
          value = "default"
      },
      {
          name = "password_encryption"
          value = "scram-sha-256"
      },
      {
          name = "ssl_min_protocol_version"
          value = "TLSv1.3"
      },
      {
          name = "log_replication_commands"
          value = 1
      },
      {
          name = "rds.force_ssl"   # Enforce SSL connections
          value = 1
      }
      ]
    },
*/
   db_parm_group_2  = {    
      name = "dmt-custom-aurora-cluster-postgres17-db-instance-parameter-group"     
      description = "Aurora Cluster Postgres 17 DB Instance customized parameter group that includes USPTO security hardening requirements"
      use_name_prefix = false
      family = "aurora-postgresql17"
      skip_destroy = true

      parameters = [
        {
          name = "log_connections"
		  value = 1
        },
        {
          name = "log_disconnections"
		  value = 1
        },
      {
          name = "log_hostname"
		  value = 1
      },
      {
          name = "shared_preload_libraries"
          value = "pg_stat_statements,pg_tle,pg_cron,pgaudit,orafce,auto_explain,pg_prewarm,pg_hint_plan,pg_bigm,pg_similarity,plprofiler,pglogical"
          apply_method = "pending-reboot"
      },
      {
          name = "log_destination"
          value = "csvlog"
      },
      {
          name = "log_line_prefix"
          value = "%m:%r:%u@%d:[%p]:%l:%e:%s:%v:%x:%c:%q%a:"   
      },
      {
          name = "log_statement"
          value = "ddl"
      },
       {
          name = "log_min_messages"
          value = "WARNING"
      },
      {
          name = "log_min_error_statement"
          value = "WARNING"
      },
      {
          name = "debug_print_parse"
          value = 0
      },
      {
          name = "debug_print_rewritten"
          value = 0
      },
      {
          name = "debug_print_plan"
          value = 0
      },
      {
          name = "debug_pretty_print"
          value = 1
      },
      {
          name = "log_error_verbosity"
          value = "verbose"
      },     
      {
          name = "log_replication_commands"
          value = 1
      }
      ]
    }          
}

## Cluster Parameter Group configuration variable
cluster_param_group_configs = {
  cluster_group_1 = {
    name = "dmt-custom-aurora-cluster-postgres17-parameter-group"
    engine_family = "aurora-postgresql17"
    description = "Aurora Cluster Postgres 17 Parameter Group that includes USPTO security hardening requirements"
    engine = "aurora-postgresql"
  }
}

## RDS variables

##  Creates individual RDS database instances
##  To delete an individual database instance, remove or comment out the database configuration entry section from the configuration variable 
##  If there is only one entry for a type, you can set the boolean variable to false which will delete rds instance or aurora cluster

rds_database_configs = {
  rds_db_1 = {
    identifier = "projtmpl-postgres-dev-1"
    engine = "postgres"
    major_engine_version = "17"
    engine_version = "17.5"
    family = "postgres17"
    instance_class = "db.m5.2xlarge"
    license_model = "postgresql-license"
    allocated_storage = 100
    max_allocated_storage = 1000
    storage_type = "gp3"
    db_name = "dflt_proj_db" 
    username = "db_pg_mstrusr"
    port = "5435"
    db_subnet_group_name = "main_subnet_group"
    maintenance_window = "Mon:00:00-Mon:03:00"
    backup_window = "03:00-06:00"
    enabled_cloudwatch_logs_exports = ["postgresql", "upgrade"]
    backup_retention_period = 7
    performance_insights_retention_period = 7
    character_set_name = "UTF8"
    monitoring_interval = 5
    cloudwatch_log_group_retention_in_days = 365
    keep_on_tag = "Mo+Tu+We+Th+Fr:06-20"
    create_db_option_grp = false
    create_db_parameter_grp = false
    parameter_group_name = "rds-postgres-17-db-parameter-group"
    iam_database_authentication_enabled = true
    auto_minor_version_upgrade = true
  }
}


aurora_cluster_configs = {
  aurora_cluster_1 = {
## Main Cluster Creation Parameter Information
    name                            = "dmt-iamrole-aurora-postgres17-cluster-dev"
    engine                          = "aurora-postgresql"   ## Valid Values: aurora, aurora-mysql, aurora-postgresql
    engine_version                   = "17.5"
    engine_mode                     = "provisioned"    ## Valid values:  global, multimaster, parallelquery, provisioned, serverless
    allow_major_version_upgrade     =  false
    auto_minor_version_upgrade      =  true
    deletion_protection             = false
    apply_immediately               = true
    is_primary_cluster              = true
    db_cluster_parameter_group_name = "dmt-custom-aurora-cluster-postgres17-parameter-group"
    database_insights_mode          = "standard"
    ca_cert_identifier				= "rds-ca-rsa2048-g1"
    keep_on_tag                     = "Mo+Tu+We+Th+Fr:07-18"   
	publicly_accessible				= false
	autoscaling_enabled             = false       
    manage_master_user_password     = false
    manage_master_user_password_rotation = false

## Cluster Networking Parameters 
    port                            = 5466
    network_type                    = "IPV4"

## Master User and Initital Database Information    
    database_name                   = "dmt_iamrole_db"
    master_username                 = "dmt_admin"

##  Storage parameters
    storage_encrypted               = true
    storage_type                    = "aurora-iopt1"

##  Backup and Maintenance Windows Parameters
    backup_retention_period         = 7
	preferred_backup_window         = "03:00-06:00"
	preferred_maintenance_window    = "Mon:00:00-Mon:03:00"    
   
## Cluster Snapshot Parameters   
    copy_tags_to_snapshot           = true
    final_snapshot_identifier       = "dmt-iamrole-aurora-postgres17-cluster-dev-final-snapshot"
    skip_final_snapshot             = true

##  Cloudwatch Parameters                   
    create_cloudwatch_log_group                     = true
    cloudwatch_log_group_class                      = "STANDARD"  
    cloudwatch_log_group_retention_in_days          = 7     
    cloudwatch_log_group_skip_destroy               = false
    enabled_cloudwatch_logs_exports                 = ["postgresql"] # Suported types audit, error, general, slowquery, postgresql
    monitoring_interval								= 60
    
## Cluster related variables  
    cluster_use_name_prefix                         = false
    cluster_monitoring_interval                     = 30
    cluster_performance_insights_enabled            = true
    cluster_performance_insights_retention_period   = 7  ## Valid values are: [7, 31, 62, 93, 124, 155, 186, 217, 248, 279, 310, 341, 372, 403, 434, 465, 496, 527, 558, 589, 620, 651, 682, 713, 731]
    cluster_scalability_type                        = "standard"

##  Boolean Variables to create AWS resources associated with Aurora Cluster
    create_db_parameter_group                       = false
    create_db_subnet_group                          = false
    create_security_group                           = false
    create_monitoring_role                          = false
    create_db_cluster_parameter_group               = false
    autoscaling_enabled                             = false
    iam_database_authentication_enabled             = true

    instances = {
      ###  First instance is the writer instance
      one = {
        instance_class                = "db.x2g.large"
        publicly_accessible           = false
        db_parameter_group_name       = "dmt-custom-aurora-cluster-postgres17-db-instance-parameter-group" 
        identifier                    = "dmt-iamrole-postgres17-db-instance-dev-1"
        publicly_accessible           = false
        deletion_protection           = false
        auto_minor_version_upgrade    = true
        copy_tags_to_snapshot         = true
        apply_immediately             = true
        tags = {
            Name = "dmt-iamrole-postgres17-db-instance-dev-1"
          }
      }
      two = {
        instance_class                = "db.x2g.large"
        publicly_accessible           = false
        db_parameter_group_name       = "dmt-custom-aurora-cluster-postgres17-db-instance-parameter-group" 
        identifier                    = "dmt-iamrole-postgres17-db-instance-dev-2"
        publicly_accessible           = false
        deletion_protection           = false
        auto_minor_version_upgrade    = true
        copy_tags_to_snapshot         = true
        apply_immediately             = true
        tags = {
            Name = "dmt-iamrole-postgres17-db-instance-dev-2"
          }
      }
    }
  }
}

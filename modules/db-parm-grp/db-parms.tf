module "parm_group" {
    # checkov:skip=CKV_AWS_133:Ensure that RDS instances has backup policy
    # checkov:skip=CKV_AWS_157:Ensure that RDS instances have Multi-AZ enabled
    # checkov:skip=CKV_AWS_129:Ensure that respective logs of Amazon Relational Database Service (Amazon RDS) are enabled
    # checkov:skip=CKV_AWS_118:Ensure that enhanced monitoring is enabled for Amazon RDS instances
    # checkov:skip=CKV_AWS_293:Ensure that AWS database instances have deletion protection enabled
    # checkov:skip=CKV_AWS_353:Ensure that RDS instances have performance insights enabled
    # checkov:skip=CKV_AWS_338:Ensure CloudWatch log groups retains logs for at least 1 year
    # checkov:skip=CKV_AWS_304:Ensure Secrets Manager secrets should be rotated within 90 days
    # checkov:skip=CKV2_AWS_60:Ensure RDS instance with copy tags to snapshots is enabled
    source = "git::https://github.com/terraform-aws-modules/terraform-aws-rds.git?ref=9122d19b2ff1e9114ae328fec988715cdd56bf5f"  ##  Version 6.12.0   

    identifier = "n/a"  ##  This is needed by terraform as to not create an error..  may be checkov

    for_each =  var.create_db_parameter_grp  ? var.db_param_group_configs : {}
    
    create_db_instance = false
    create_db_option_group = false
    create_db_subnet_group = false

    create_db_parameter_group           = var.create_db_parameter_grp
    parameter_group_name                = each.value.name
    parameter_group_description         = each.value.description
    family                              = each.value.family
    parameters                          = each.value.parameters
    parameter_group_use_name_prefix     = false
#   parameter_group_skip_destroy        = each.value.skip_destroy

    db_parameter_group_tags = {
      Name = "${each.value.name}"
    }    
}
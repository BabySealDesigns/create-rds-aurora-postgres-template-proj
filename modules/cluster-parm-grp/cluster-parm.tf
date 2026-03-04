
resource "aws_rds_cluster_parameter_group" "cluster_parm" {
  for_each =  var.create_cluster_parameter_grp  ? var.cluster_param_group_configs : {}

  name = each.value.name
  family = each.value.engine_family
  description = each.value.description
  
  dynamic "parameter" {
    for_each = var.db_cluster_parameter_group_parameters[each.value.engine]

    content {
      name         = parameter.value.name
      value        = parameter.value.value
      apply_method = parameter.value.apply_method
    }
  }

  tags = {
    Name = "${each.value.name}"
  }
}
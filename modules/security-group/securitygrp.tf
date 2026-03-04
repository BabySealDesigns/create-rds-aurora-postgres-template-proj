

module "rds_default_sg" {
	# checkov:skip=CKV2_AWS_5:Ensure that Security Groups are attached to another resource
	source = "git::https://github.com/terraform-aws-modules/terraform-aws-security-group.git?ref=0bcde4930d6dc5cd847cc89460b012e3db760063" # commit hash of version 5.1.0

    for_each = var.create_rds_default_sg ? var.rds_default_sg_configs : {}
    
    create          = var.create_rds_default_sg
    create_sg       = var.create_rds_default_sg
    use_name_prefix = false
    
    name            = each.value.name
    description     = each.value.description 
    vpc_id          = var.dmt_vpc_id 
    
    ingress_with_cidr_blocks  = each.value.ingress_with_cidr_blocks
    egress_with_cidr_blocks   = each.value.egress_with_cidr_blocks

    tags = {
      Name = "${each.value.name}"
    }
}
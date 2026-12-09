resource "aws_db_subnet_group" "dsgrp" {
  
    for_each = { for subnet_group in var.db_subnet_assosiate : subnet_group.name => subnet_group }
   
    name = each.value.name 
    subnet_ids = each.value.subnets_id
}


resource "aws_db_instance" "this2" {
  
  for_each = { for k in var.rds_details : k.identifier => k }
    allocated_storage           = each.value.allocated_storage
    auto_minor_version_upgrade  = each.value.auto_minor_version_upgrade    
    backup_retention_period     = each.value.backup_retention_period 
    db_subnet_group_name        = each.value.db_subnet_group_name 
    engine                      = each.value.engine
    engine_version              = each.value.engine_version
    identifier                  = each.value.identifier
    instance_class              = each.value.instance_class
    multi_az                    = each.value.multi_az
    password                    = each.value.password
    username                    = each.value.username
    skip_final_snapshot         = each.value.skip_final_snapshot

   depends_on = [
    aws_db_subnet_group.dsgrp
  ]
}
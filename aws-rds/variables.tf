variable "region" {
  type = string
  default = "ap-south-1"
}
variable "db_subnet_assosiate" {
  type = list(object({
    name             = string
    subnets_id        = list(string)
  }))
  default = [{
    name             = "hsit-stage-db-subnets"
    subnets_id        = ["subnet-02a79dcc421aa0d4a", "subnet-096e200c6375acfdc"]
    }
  ]
}

variable "rds_details" {
  type = list(object({
    allocated_storage          = string
    auto_minor_version_upgrade = optional(bool)
    backup_retention_period    = optional(number)
    db_subnet_group_name       = string
    engine                     = string
    engine_version             = string
    identifier                 = string
    instance_class             = string
    multi_az                   = bool
    password                   = string
    username                   = string
    skip_final_snapshot        = bool
  }))
  default = [
    {
      allocated_storage          = 50
      auto_minor_version_upgrade = false
      backup_retention_period    = 7
      db_subnet_group_name       = "hsit-stage-db-subnets"
      engine                     = "mysql"
      engine_version             = "8.4.11"
      identifier                 = "hsit-instance-demo"
      instance_class             = "db.c6gd.medium"
      multi_az                   = false
      password                   = "StrongPassword123"
      username                   = "hsitapp"
      skip_final_snapshot        = false
    }
  ]
}
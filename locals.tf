locals {
  common_tags = {
    Project = var.project
    Environment = var.environment
    Terraform = true
  }
  az_names = data.aws_availability_zones.available.names
  vpc_final_tags = merge(local.common_tags, {Name = "${var.project}-${var.environment}"}, var.vpc_tags)
  igw_final_tags = merge(local.common_tags, {Name = "${var.project}-${var.environment}"}, var.igw_tags)
  private_subnet_final_tags = merge(local.common_tags, var.private_subnet_tags)
  public_subnet_final_tags = merge(local.common_tags, var.public_subnet_tags)
  database_subnet_final_tags = merge(local.common_tags, var.database_subnet_tags)
  public_rt_final_tags = merge(local.common_tags, var.public_rt_table_tags)
  private_rt_final_tags = merge(local.common_tags, var.private_rt_table_tags)
  database_rt_final_tags = merge(local.common_tags, var.database_rt_table_tags)

}
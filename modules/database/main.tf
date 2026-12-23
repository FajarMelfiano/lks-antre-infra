resource "aws_db_subnet_group" "this" {
  # TODO: Configure RDS subnet group (name, subnet_ids = var.data_subnet_ids) (see Section 4.4)

  tags = { Name = "${var.prefix}-db-subnet-group" }
}

resource "aws_db_instance" "this" {
  # TODO: Configure PostgreSQL 17 RDS instance (identifier, engine, engine_version, instance_class,
  #       allocated_storage, storage_type, storage_encrypted, db_name, username, password,
  #       db_subnet_group_name, vpc_security_group_ids, publicly_accessible = false,
  #       multi_az, backup_retention_period, skip_final_snapshot, deletion_protection) (see Section 4.4)

  tags = { Name = "${var.prefix}-db" }
}

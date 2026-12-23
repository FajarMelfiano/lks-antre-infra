resource "aws_db_subnet_group" "this" {
  name       = "${var.prefix}-db-subnet-group"
  subnet_ids = var.data_subnet_ids
  tags       = { Name = "${var.prefix}-db-subnet-group" }
}

resource "aws_db_instance" "this" {
  identifier              = "${var.prefix}-db"
  engine                  = "postgres"
  engine_version          = "17"
  instance_class          = "db.t3.micro"
  allocated_storage       = 20
  storage_type            = "gp3"
  storage_encrypted       = true
  db_name                 = var.db_name
  username                = var.db_username
  password                = var.db_password
  db_subnet_group_name    = aws_db_subnet_group.this.name
  vpc_security_group_ids  = [var.rds_sg_id] # TODO: verify SG & publicly_accessible in Section 4.4
  publicly_accessible     = false
  multi_az                = false
  backup_retention_period = 1
  skip_final_snapshot     = true
  deletion_protection     = false
  tags                    = { Name = "${var.prefix}-db" }
}

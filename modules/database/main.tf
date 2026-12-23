resource "aws_db_subnet_group" "this" {
  # TODO: Configure RDS subnet group in var.data_subnet_ids (see Section 4.4)
}

resource "aws_db_instance" "this" {
  # TODO: Configure PostgreSQL 17 RDS instance (db.t3.micro, 20 GB gp3, encrypted,
  #       private/not publicly accessible, vpc_security_group_ids = [var.rds_sg_id],
  #       backup retention, and Name tag) (see Section 4.4)
}

resource "aws_redshift_cluster" "redshift_cluster" {
  cluster_identifier = var.cluster_identifier
  database_name = var.db_name
  master_username = var.master_username
  master_password = var.master_password

  node_type = var.redshift_node_type
  cluster_type = var.redshift_cluster_type

  vpc_security_group_ids = [ aws_security_group.redshift_sg.id ]
  cluster_subnet_group_name = aws_redshift_subnet_group.default.name

  iam_roles = [ aws_iam_role.redshift_role.arn ]
  default_iam_role_arn = aws_iam_role.redshift_role.arn

  publicly_accessible = false
  skip_final_snapshot = true
}
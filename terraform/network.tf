resource "aws_vpc" "redshift_vpc" {
  cidr_block = var.vpc.vpc_cidr
  region = "us-east-1"
  tags = var.tags
}

resource "aws_subnet" "redshift_a" {
  vpc_id = aws_vpc.redshift_vpc.id
  cidr_block = var.vpc.subnet_a_cidr
}

resource "aws_subnet" "redshift_b" {
  vpc_id = aws_vpc.redshift_vpc.id
  cidr_block = var.vpc.subnet_b_cidr
}

resource "aws_redshift_subnet_group" "default" {
  name = "redshift-subnet-group"
  subnet_ids = [ 
    aws_subnet.redshift_a.id,
    aws_subnet.redshift_b.id
   ]
}

resource "aws_security_group" "redshift_sg" {
  vpc_id = aws_vpc.redshift_vpc.id

  # No ingress allowed; Use the Data API
  # allow redshift to reach s3
  egress {
    from_port = 0
    to_port = 0
    protocol = -1
    cidr_blocks = [ "0.0.0.0/0" ]
  }
}
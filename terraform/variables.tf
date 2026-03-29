variable "tags" {
  type = map(string)
  default = {
    
  }
}

variable "aws_profile" {
  type    = string
  default = "dev"
}

variable redshift_node_type {
    default = "ra3.large"
}

variable redshift_cluster_type {
    default = "single-node"
}

variable "cluster_identifier" {
  default = "redshift-tickit-demo"
}

variable "db_name" {
  default = "dev"
}

variable "master_username" {
  default = "admin"
}

variable "master_password" {
  sensitive = true
}

variable "vpc" {
  type = object({
    vpc_cidr = string,
    subnet_a_cidr = string,
    subnet_b_cidr = string
  })
}
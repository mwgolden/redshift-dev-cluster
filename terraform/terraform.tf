terraform {
    required_providers {
      aws = {
        source = "hashicorp/aws"
      }
    }
    backend "s3" {
      bucket = "com.wgolden.tfstate"
      key = "redshift-test-env"
      region = "us-east-1"
    }
}
terraform {
  backend "s3" {
    bucket         = "likhilchandra-terraform-state-bucket"
    key            = "prod/webserver/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "likhilchandra-terraform-lock-table"
    encrypt        = true
  }
}

terraform {
  backend "s3" {
    profile = "default"
    bucket = "qadeploymenttfbackend"
    dynamodb_table = "qadeploymenttfbackend"
    region = "eu-west-1"    
    key = "qaprivateingressclass/terraform/tfstate"
    encrypt = true
    
  }
}
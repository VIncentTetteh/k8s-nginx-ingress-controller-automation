terraform {
  backend "s3" {
    profile = "default"
    bucket = "devtfbackendlock"
    dynamodb_table = "devtfbackendlock"
    region = "eu-west-1"    
    key = "devprivateingressclass/terraform/tfstate"
    encrypt = true
    
  }
}
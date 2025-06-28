terraform {
  backend "s3" {
    profile = "default"
    bucket = "devtfbackendlock"
    region = "eu-west-1"    
    key = "devingress/terraform/tfstate"
    encrypt = true
  }
}

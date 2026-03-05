terraform {
  backend "s3" {
    bucket         = "linky-infra-state"
    key            = "terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "linky-devops-opentofu-locks"
    encrypt        = true
  }
}

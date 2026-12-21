terraform {
  backend "s3" {
    bucket         = "my-project-terraform-capacity"
    key            = "infra/terraform.tfstate"
    region         = "us-east-1"
    encrypt        = true
  }
}
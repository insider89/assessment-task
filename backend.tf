terraform {
  backend "s3" {
    bucket = "amzn-mugglepay-candidate-bucket"
    key    = "assessment.tfstate"
    region = "us-east-2"
  }
}
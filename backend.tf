terraform {
  backend "s3" {
    bucket       = "ajay-streaming-app-tfstate-us-east-1"
    key          = "eks-streaming-app/terraform.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true
  }
}
